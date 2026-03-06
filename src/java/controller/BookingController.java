package controller;

import com.google.gson.Gson;
import dao.BookingDAO;
import dao.RoomDAO;
import model.Booking;
import service.BookingService;
import util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "BookingController", urlPatterns = { "/BookingController" })
public class BookingController extends HttpServlet {
    private BookingService bookingService;
    private Gson gson = new Gson();

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            this.bookingService = new BookingService(new BookingDAO(conn), new RoomDAO(conn),
                    new dao.ReservationDAO(conn));
        } catch (Exception e) {
            throw new ServletException("Failed to initialize BookingService", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            if ("list".equalsIgnoreCase(action)) {
                List<Booking> list = bookingService.getAllBookings();
                response.getWriter().write(gson.toJson(list));
            } else if ("get".equalsIgnoreCase(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Booking b = bookingService.getBookingById(id);
                response.getWriter().write(gson.toJson(b));
            }
        } catch (Exception e) {
            response.setStatus(500);
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("error", e.getMessage());
            response.getWriter().write(gson.toJson(error));
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");

        try {
            if ("updateStatus".equalsIgnoreCase(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");
                bookingService.updateBookingStatus(id, status);
                response.getWriter().write("{\"success\": true}");
            } else if ("sendBill".equalsIgnoreCase(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Booking b = bookingService.getBookingById(id);
                if (b != null) {
                    util.EmailUtility.sendInvoice(b);
                    response.getWriter().write("{\"success\": true}");
                } else {
                    response.setStatus(404);
                    response.getWriter().write("{\"success\": false, \"error\": \"Booking not found\"}");
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean success = bookingService.deleteBooking(id);
                response.getWriter().write("{\"success\": " + success + "}");
            }
        } catch (Exception e) {
            response.setStatus(500);
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("error", e.getMessage());
            response.getWriter().write(gson.toJson(error));
        }
    }
}
