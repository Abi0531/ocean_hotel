package controller;

import com.google.gson.Gson;
import dao.ReservationDAO;
import model.Reservation;
import service.ReservationService;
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

@WebServlet(name = "ReservationController", urlPatterns = { "/ReservationController" })
public class ReservationController extends HttpServlet {

    private ReservationService reservationService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            ReservationDAO reservationDAO = new ReservationDAO(conn);
            dao.RoomDAO roomDAO = new dao.RoomDAO(conn);
            reservationService = new ReservationService(reservationDAO, roomDAO);
            gson = new Gson();
        } catch (Exception e) {
            throw new ServletException("Database Connection Failed", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");

        if (action == null) {
            action = "list";
        }

        Map<String, Object> errorMap = new HashMap<>();

        switch (action) {
            case "list":
                List<Reservation> list = reservationService.getAllReservations();
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write(gson.toJson(list));
                break;

            case "get":
                try {
                    String idStr = request.getParameter("id");
                    if (idStr == null) {
                        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                        errorMap.put("error", "ID parameter is missing");
                        response.getWriter().write(gson.toJson(errorMap));
                        return;
                    }
                    int id = Integer.parseInt(idStr);
                    Reservation res = reservationService.getReservationById(id);
                    if (res != null) {
                        response.setStatus(HttpServletResponse.SC_OK);
                        response.getWriter().write(gson.toJson(res));
                    } else {
                        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                        errorMap.put("error", "Reservation not found");
                        response.getWriter().write(gson.toJson(errorMap));
                    }
                } catch (NumberFormatException e) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    errorMap.put("error", "Invalid ID format");
                    response.getWriter().write(gson.toJson(errorMap));
                }
                break;

            case "delete":
                try {
                    String idStr = request.getParameter("id");
                    if (idStr == null) {
                        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                        errorMap.put("error", "ID parameter is missing");
                        response.getWriter().write(gson.toJson(errorMap));
                        return;
                    }
                    int id = Integer.parseInt(idStr);
                    if (reservationService.deleteReservation(id)) {
                        response.setStatus(HttpServletResponse.SC_OK);
                        response.getWriter().write("{\"success\": true, \"message\": \"Deleted successfully\"}");
                    } else {
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        errorMap.put("error", "Failed to delete");
                        response.getWriter().write(gson.toJson(errorMap));
                    }
                } catch (NumberFormatException e) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    errorMap.put("error", "Invalid ID format");
                    response.getWriter().write(gson.toJson(errorMap));
                }
                break;

            default:
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                errorMap.put("error", "Invalid action: " + action);
                response.getWriter().write(gson.toJson(errorMap));
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");

        Map<String, Object> errorMap = new HashMap<>();

        if ("updateStatus".equals(action)) {
            try {
                String idStr = request.getParameter("id");
                String status = request.getParameter("status");

                if (idStr == null || status == null) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    errorMap.put("error", "Missing parameters");
                    response.getWriter().write(gson.toJson(errorMap));
                    return;
                }

                int id = Integer.parseInt(idStr);
                if (reservationService.updateReservationStatus(id, status)) {
                    response.setStatus(HttpServletResponse.SC_OK);
                    response.getWriter().write("{\"success\": true, \"message\": \"Status updated\"}");
                } else {
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    errorMap.put("error", "Failed to update status");
                    response.getWriter().write(gson.toJson(errorMap));
                }
            } catch (NumberFormatException e) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                errorMap.put("error", "Invalid ID format");
                response.getWriter().write(gson.toJson(errorMap));
            }
        } else if ("sendBill".equals(action)) {
            try {
                String idStr = request.getParameter("id");
                if (idStr == null) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    errorMap.put("error", "Missing ID");
                    response.getWriter().write(gson.toJson(errorMap));
                    return;
                }
                int id = Integer.parseInt(idStr);
                Reservation res = reservationService.getReservationById(id);
                if (res != null) {
                    util.EmailUtility.sendInvoice(res);
                    response.setStatus(HttpServletResponse.SC_OK);
                    response.getWriter().write("{\"success\": true, \"message\": \"Invoice sent to guest email\"}");
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    errorMap.put("error", "Reservation not found");
                    response.getWriter().write(gson.toJson(errorMap));
                }
            } catch (Exception e) {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                errorMap.put("error", e.getMessage());
                response.getWriter().write(gson.toJson(errorMap));
            }
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            errorMap.put("error", "Invalid action: " + action);
            response.getWriter().write(gson.toJson(errorMap));
        }
    }
}
