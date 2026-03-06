package controller;

import dao.ReservationDAO;
import dao.RoomDAO;
import model.Customer;
import model.Reservation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import util.DBConnection;
import util.EmailUtility;

@WebServlet(name = "BookingServlet", urlPatterns = { "/BookingServlet" })
public class BookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String baseRef = "OVR-" + Long.toHexString(System.currentTimeMillis()).toUpperCase().substring(5);
        System.out.println("BookingServlet: Starting booking process for Ref: " + baseRef);

        try {
            // Retrieve session customer
            HttpSession session = request.getSession(false);
            Customer customer = (session != null) ? (Customer) session.getAttribute("loggedInCustomer") : null;
            Integer customerId = (customer != null) ? customer.getCustomerId() : null;

            // Stay info
            String checkInStr = request.getParameter("checkInDate");
            String checkOutStr = request.getParameter("checkOutDate");
            int numGuests = Integer.parseInt(request.getParameter("numGuests"));

            // typeId: try to get from hidden, fallback to 0 (since we support multiple
            // types now,
            // but the DB schema still has a single room_type_id column)
            String typeIdStr = request.getParameter("typeId");
            int typeId = (typeIdStr != null && !typeIdStr.isEmpty()) ? Integer.parseInt(typeIdStr) : 0;

            // Guest Details
            String guestFirstName = request.getParameter("firstName");
            String guestLastName = request.getParameter("lastName");
            String guestEmail = request.getParameter("guestEmail");
            String guestPhone = request.getParameter("guestPhone");
            String guestCountry = request.getParameter("guestCountry");
            String specialRequests = request.getParameter("specialReq");

            // Cost parameters
            BigDecimal totalRoomRate = new BigDecimal(request.getParameter("roomCost"));
            String addOnsStr = request.getParameter("addOns");
            BigDecimal addOnsCost = new BigDecimal(request.getParameter("addOnsCost"));
            BigDecimal totalAmount = new BigDecimal(request.getParameter("totalCost"));

            // Room selections - multiple roomIds parameters
            String[] roomIdsStr = request.getParameterValues("roomIds");
            List<Integer> roomIds = new ArrayList<>();
            if (roomIdsStr != null) {
                System.out.println("BookingServlet: Received " + roomIdsStr.length + " roomIds");
                for (String id : roomIdsStr) {
                    roomIds.add(Integer.parseInt(id));
                }
            } else {
                System.out.println("BookingServlet: WARNING - No roomIds received in request!");
            }

            // Calculate nights
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            java.util.Date checkIn = sdf.parse(checkInStr);
            java.util.Date checkOut = sdf.parse(checkOutStr);
            long diffInMillies = Math.abs(checkOut.getTime() - checkIn.getTime());
            long diff = diffInMillies / (24 * 60 * 60 * 1000);
            int numNights = (int) diff;

            Reservation res = new Reservation();
            res.setBookingRef(baseRef);
            res.setCustomerId(customerId);
            res.setGuestFirstName(guestFirstName);
            res.setGuestLastName(guestLastName);
            res.setGuestEmail(guestEmail);
            res.setGuestPhone(guestPhone);
            res.setGuestCountry(guestCountry);
            res.setCheckInDate(new Date(checkIn.getTime()));
            res.setCheckOutDate(new Date(checkOut.getTime()));
            res.setNumGuests(numGuests);
            res.setNumNights(numNights);
            res.setRoomTypeId(typeId);
            res.setTotalRoomRate(totalRoomRate);
            res.setAddOns(addOnsStr);
            res.setAddOnsCost(addOnsCost);
            res.setTotalAmount(totalAmount);
            res.setSpecialRequests(specialRequests);
            res.setStatus("Pending");
            res.setEmailToken(UUID.randomUUID().toString());

            System.out.println("BookingServlet: Saving reservation to database...");
            try (Connection conn = DBConnection.getDatabaseConnection()) {
                conn.setAutoCommit(false); // start transaction
                try {
                    ReservationDAO resDAO = new ReservationDAO(conn);
                    int reservationId = resDAO.addReservation(res);
                    res.setReservationId(reservationId);
                    System.out.println("BookingServlet: Reservation ID created: " + reservationId);

                    resDAO.addReservationRooms(reservationId, roomIds);
                    System.out.println("BookingServlet: Rooms linked to reservation.");

                    RoomDAO roomDAO = new RoomDAO(conn);
                    for (int roomId : roomIds) {
                        roomDAO.updateRoomStatus(roomId, "Reserved");
                    }
                    System.out.println("BookingServlet: Room statuses updated to 'Reserved'.");

                    conn.commit();
                    System.out.println("BookingServlet: Transaction committed successfully.");
                } catch (Exception ex) {
                    System.err.println("BookingServlet: Transaction failed, rolling back. Error: " + ex.getMessage());
                    conn.rollback();
                    throw ex;
                }
            }

            // Attempt to send email async
            System.out.println("BookingServlet: Attempting to send confirmation email...");
            try {
                EmailUtility.sendBookingConfirmation(res);
                System.out.println("BookingServlet: Email utility called.");
            } catch (Exception emailEx) {
                System.err.println("BookingServlet: ERROR calling EmailUtility: " + emailEx.getMessage());
                emailEx.printStackTrace();
            }

            // Redirect to a confirmation page or success param
            response.sendRedirect(request.getContextPath() + "/User/booking.jsp?success=true&ref=" + baseRef);

        } catch (Exception e) {
            System.err.println("BookingServlet: FATAL ERROR in doPost: " + e.getMessage());
            e.printStackTrace();
            // Redirect with error
            response.sendRedirect(request.getContextPath() + "/User/booking.jsp?error=true");
        }
    }
}
