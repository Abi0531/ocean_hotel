package controller;

import util.DBConnection;
import dao.ReservationDAO;
import dao.RoomDAO;
import dao.BookingDAO;
import model.Reservation;
import model.Booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ActionHandlerServlet", urlPatterns = { "/ActionHandlerServlet" })
public class ActionHandlerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String token = request.getParameter("token");

        System.out.println("ActionHandler: Received request - Action: " + action + ", Token: " + token);

        if (action == null) {
            sendResponse(request, response, "Invalid Request", "The action parameter is missing.",
                    "#d32f2f", "exclamation-circle");
            return;
        }

        // Token is required for guest actions, ID for staff actions
        if ("staffConfirm".equalsIgnoreCase(action)) {
            handleStaffConfirm(request, response);
            return;
        }

        if (token == null) {
            sendResponse(request, response, "Invalid Request", "The security token is missing.",
                    "#d32f2f", "exclamation-circle");
            return;
        }

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            ensureEmailTokenColumnExists(conn);
            ensureBookingStatusEnumUpdated(conn);
            ensureReservationStatusEnumUpdated(conn);

            conn.setAutoCommit(false); // Start transaction
            try {
                ReservationDAO resDAO = new ReservationDAO(conn);
                RoomDAO roomDAO = new RoomDAO(conn);
                BookingDAO bookingDAO = new BookingDAO(conn);

                Reservation res = resDAO.getReservationByToken(token);

                // 1. Check if reservation exists
                if (res == null) {
                    System.err.println("ActionHandler: No reservation found for token: " + token);
                    sendResponse(request, response, "Reservation Not Found",
                            "We couldn't find a reservation matching this secure token.",
                            "#d32f2f", "search");
                    return;
                }

                // 2. Check if already processed
                if ("Confirmed".equalsIgnoreCase(res.getStatus())
                        || "Cancelled".equalsIgnoreCase(res.getStatus())) {
                    System.out.println("ActionHandler: Reservation " + res.getBookingRef() + " already processed.");
                    sendResponse(request, response, "Request Already Processed",
                            "This reservation (Ref: " + res.getBookingRef()
                                    + ") has already been confirmed or cancelled.",
                            "#1a73e8", "info-circle");
                    return;
                }

                List<Integer> roomIds = resDAO.getRoomIdsByReservationId(res.getReservationId());

                if ("confirm".equalsIgnoreCase(action)) {
                    System.out.println("ActionHandler: Confirming " + res.getBookingRef() + "...");
                    resDAO.updateReservationStatus(res.getReservationId(), "Confirmed");
                    int bookingId = bookingDAO.createBookingFromReservation(res, "Pending");

                    if (roomIds != null && !roomIds.isEmpty()) {
                        bookingDAO.addBookingRooms(bookingId, roomIds);
                        for (int roomId : roomIds) {
                            roomDAO.updateRoomStatus(roomId, "Occupied");
                        }
                    }

                    conn.commit();

                    // NEW: Send Final Confirmation with QR Code
                    try {
                        model.Booking booking = bookingDAO.getBookingById(bookingId);
                        if (booking != null) {
                            util.EmailUtility.sendBookingFinalConfirmation(booking);
                            System.out.println(
                                    "ActionHandler: Triggered final confirmation email for " + res.getBookingRef());
                        }
                    } catch (Exception emailEx) {
                        System.err.println("ActionHandler: Error triggering final email: " + emailEx.getMessage());
                    }

                    sendResponse(request, response, "Booking Successfully Confirmed!",
                            "Your booking (Ref: " + res.getBookingRef()
                                    + ") is now confirmed. A confirmation email with your check-in QR code has been sent to your inbox.",
                            "#28a745", "check-circle");

                } else if ("cancel".equalsIgnoreCase(action)) {
                    System.out.println("ActionHandler: Cancelling " + res.getBookingRef() + "...");
                    resDAO.updateReservationStatus(res.getReservationId(), "Cancelled");

                    if (roomIds != null && !roomIds.isEmpty()) {
                        for (int roomId : roomIds) {
                            roomDAO.updateRoomStatus(roomId, "Available");
                        }
                    }

                    conn.commit();
                    sendResponse(request, response, "Reservation Cancelled",
                            "Your reservation (Ref: " + res.getBookingRef() + ") has been successfully cancelled.",
                            "#dc3545", "times-circle");
                } else {
                    sendResponse(request, response, "Invalid Action", "The action requested is not recognized.",
                            "#d32f2f", "question-circle");
                }

            } catch (Exception ex) {
                if (conn != null)
                    conn.rollback();
                System.err.println("ActionHandler: Transaction Error - " + ex.getMessage());
                ex.printStackTrace();
                sendResponse(request, response, "Processing Error",
                        "An error occurred while updating your reservation: " + ex.getMessage(),
                        "#d32f2f", "exclamation-triangle");
            }
        } catch (Exception e) {
            System.err.println("ActionHandler: Database Error - " + e.getMessage());
            e.printStackTrace();
            sendResponse(request, response, "Database Error", "Unable to connect to the reservation system.",
                    "#d32f2f", "server");
        }
    }

    private void ensureEmailTokenColumnExists(Connection conn) {
        try (PreparedStatement stmt = conn.prepareStatement(
                "ALTER TABLE reservation ADD COLUMN email_token VARCHAR(100)")) {
            stmt.executeUpdate();
            System.out.println("ActionHandler: Added missing email_token column.");
        } catch (SQLException e) {
            // State 42S21 or Error 1060 means column already exists
            if (!"42S21".equals(e.getSQLState()) && e.getErrorCode() != 1060) {
                System.err.println("ActionHandler: Failsafe column addition failed: " + e.getMessage());
            }
        }
    }

    private void ensureBookingStatusEnumUpdated(Connection conn) {
        try (PreparedStatement stmt = conn.prepareStatement(
                "ALTER TABLE booking MODIFY COLUMN status ENUM('pending', 'confirm', 'cancel', 'checked_in', 'complete') DEFAULT 'pending'")) {
            stmt.executeUpdate();
            System.out.println("ActionHandler: Updated booking status ENUM to include 'checked_in'.");
        } catch (SQLException e) {
            System.err.println("ActionHandler: Booking status update check: " + e.getMessage());
        }
    }

    private void ensureReservationStatusEnumUpdated(Connection conn) {
        try (PreparedStatement stmt = conn.prepareStatement(
                "ALTER TABLE reservation MODIFY COLUMN status ENUM('Pending', 'Confirmed', 'Cancelled', 'checked_in', 'Checked-out') DEFAULT 'Pending'")) {
            stmt.executeUpdate();
            System.out.println("ActionHandler: Updated reservation status ENUM to include 'checked_in'.");
        } catch (SQLException e) {
            System.err.println("ActionHandler: Reservation status update check: " + e.getMessage());
        }
    }

    private void handleStaffConfirm(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idParam = request.getParameter("id");
        if (idParam == null) {
            sendResponse(request, response, "Access Denied", "Missing booking ID.", "#d32f2f", "lock");
            return;
        }

        // Verify session and role (Admin=1, Staff=2) - Using snake_case as per guidance
        jakarta.servlet.http.HttpSession session = request.getSession(false);
        Integer roleId = (session != null) ? (Integer) session.getAttribute("role_id") : null;

        if (roleId == null || (roleId != 1 && roleId != 2)) {
            if ("true".equalsIgnoreCase(request.getParameter("ajax"))) {
                sendJsonResponse(response, false, "Authentication Required: Please login as Staff/Admin.");
            } else {
                sendResponse(request, response, "Authentication Required",
                        "Please login as a Staff or Admin member to confirm this check-in.",
                        "#f39c12", "user-shield");
            }
            return;
        }

        boolean isAjax = "true".equalsIgnoreCase(request.getParameter("ajax"));

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            // Failsafe checks
            ensureEmailTokenColumnExists(conn);
            ensureBookingStatusEnumUpdated(conn);
            ensureReservationStatusEnumUpdated(conn);
            BookingDAO bookingDAO = new BookingDAO(conn);
            int bookingId = Integer.parseInt(idParam);

            // Get booking details before update for a better response
            Booking booking = bookingDAO.getBookingById(bookingId);
            if (booking == null) {
                if (isAjax) {
                    sendJsonResponse(response, false, "Booking #" + bookingId + " not found.");
                } else {
                    sendResponse(request, response, "Error", "Booking not found.", "#d32f2f", "bug");
                }
                return;
            }

            bookingDAO.updateBookingStatus(bookingId, "checked_in");

            if (isAjax) {
                String guestName = booking.getGuestFirstName() + " " + booking.getGuestLastName();
                sendJsonResponse(response, true,
                        "Check-in successful for " + guestName + " (Ref: " + booking.getBookingRef() + ")");
            } else {
                sendResponse(request, response, "Check-in Successful",
                        "Guest check-in has been confirmed successfully.",
                        "#28a745", "check-circle");
            }
        } catch (Exception e) {
            if (isAjax) {
                sendJsonResponse(response, false, "Failed to update status: " + e.getMessage());
            } else {
                sendResponse(request, response, "Error", "Failed to update status: " + e.getMessage(), "#d32f2f",
                        "bug");
            }
        }
    }

    private void sendJsonResponse(HttpServletResponse response, boolean success, String message)
            throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter()
                .write("{\"success\": " + success + ", \"message\": \"" + message.replace("\"", "\\\"") + "\"}");
    }

    private void sendResponse(HttpServletRequest request,
            HttpServletResponse response, String title, String message,
            String color, String icon)
            throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        String contextPath = request.getContextPath();

        response.getWriter().println("<html>");
        response.getWriter().println("<head>");
        response.getWriter().println("<title>" + title + "</title>");
        response.getWriter().println(
                "<link rel='stylesheet' href='https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css'>");
        response.getWriter().println("<style>");
        response.getWriter().println(
                "body{font-family:'Segoe UI',Arial,sans-serif;text-align:center;padding-top:100px;background:#f5f5f5;margin:0;}");
        response.getWriter().println(
                ".card{background:white;padding:50px;border-radius:15px;display:inline-block;box-shadow:0 10px 30px rgba(0,0,0,0.1);max-width:500px;width:90%;}");
        response.getWriter().println(".icon{font-size:60px;color:" + color + ";margin-bottom:20px;}");
        response.getWriter().println("h2{color:#333;margin:0 0 15px 0;}");
        response.getWriter().println("p{color:#666;line-height:1.6;font-size:16px;margin:0 0 25px 0;}");
        response.getWriter().println(
                ".btn{background:#1a73e8;color:white;padding:12px 30px;text-decoration:none;border-radius:5px;font-weight:600;display:inline-block;transition:0.3s;}");
        response.getWriter().println(".btn:hover{background:#1557b0;opacity:0.9;}");
        response.getWriter().println("</style>");
        response.getWriter().println("</head>");
        response.getWriter().println("<body>");
        response.getWriter().println("<div class='card'>");
        response.getWriter().println("<div class='icon'><i class='fas fa-" + icon + "'></i></div>");
        response.getWriter().println("<h2>" + title + "</h2>");
        response.getWriter().println("<p>" + message + "</p>");
        response.getWriter().println("<a href='" + contextPath + "/User/home.jsp' class='btn'>Go to Home</a>");
        response.getWriter().println("</div>");
        response.getWriter().println("</body>");
        response.getWriter().println("</html>");
    }
}
