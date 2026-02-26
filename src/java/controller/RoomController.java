package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.RoomDAO;
import model.Room;
import service.RoomService;
import util.DBConnection;
import java.sql.Timestamp;
import java.util.List;
import java.sql.Connection;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "RoomController", urlPatterns = { "/RoomController" })
public class RoomController extends HttpServlet {

    private RoomService roomService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            RoomDAO roomDAO = new RoomDAO(conn);
            roomService = new RoomService(roomDAO);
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

        switch (action) {

            case "list":
                List<Room> roomList = roomService.getAllRooms();
                response.getWriter().write(gson.toJson(roomList));
                response.setStatus(HttpServletResponse.SC_OK);
                break;

            case "get":
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    Room room = roomService.getRoomById(id);
                    if (room != null) {
                        response.getWriter().write(gson.toJson(room));
                        response.setStatus(HttpServletResponse.SC_OK);
                    } else {
                        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                        Map<String, String> error = new HashMap<>();
                        error.put("error", "Room not found with id: " + id);
                        response.getWriter().write(gson.toJson(error));
                    }
                } catch (NumberFormatException e) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Invalid ID format");
                    response.getWriter().write(gson.toJson(error));
                }
                break;

            case "delete":
                try {
                    int deleteId = Integer.parseInt(request.getParameter("id"));
                    boolean deleted = roomService.deleteRoom(deleteId);

                    Map<String, String> result = new HashMap<>();
                    if (deleted) {
                        response.setStatus(HttpServletResponse.SC_OK);
                        result.put("message", "Room deleted successfully");
                    } else {
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        result.put("error", "Failed to delete room");
                    }
                    response.getWriter().write(gson.toJson(result));
                } catch (NumberFormatException e) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Invalid ID format");
                    response.getWriter().write(gson.toJson(error));
                }
                break;

            default:
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Invalid Action: " + action);
                response.getWriter().write(gson.toJson(error));
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        response.setContentType("application/json");

        if (action == null) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            Map<String, String> error = new HashMap<>();
            error.put("error", "Action Required");
            response.getWriter().write(gson.toJson(error));
            return;
        }

        switch (action) {

            case "add":
                addRoom(request, response);
                break;

            case "update":
                updateRoom(request, response);
                break;

            default:
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Invalid Action: " + action);
                response.getWriter().write(gson.toJson(error));
        }
    }

    private void addRoom(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Map<String, String> result = new HashMap<>();

        try {
            String roomNumber = request.getParameter("roomNumber");
            String roomTypeIdStr = request.getParameter("roomTypeId");
            String pricePerNightStr = request.getParameter("pricePerNight");
            String capacityStr = request.getParameter("capacity");
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            if (roomNumber == null || roomNumber.trim().isEmpty() ||
                    roomTypeIdStr == null || roomTypeIdStr.trim().isEmpty() ||
                    pricePerNightStr == null || pricePerNightStr.trim().isEmpty() ||
                    capacityStr == null || capacityStr.trim().isEmpty()) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "Mandatory fields are missing");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            double pricePerNight = Double.parseDouble(pricePerNightStr);
            int capacity = Integer.parseInt(capacityStr);
            int roomTypeId = Integer.parseInt(roomTypeIdStr);

            Room room = new Room();
            room.setRoomNumber(roomNumber);
            room.setRoomTypeId(roomTypeId);
            room.setPricePerNight(pricePerNight);
            room.setCapacity(capacity);
            room.setStatus(status != null ? status : "Available");
            room.setDescription(description);
            // created_at is default current_timestamp in db

            boolean success = roomService.addRoom(room);

            if (success) {
                response.setStatus(HttpServletResponse.SC_CREATED);
                result.put("message", "Room added successfully");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to add room");
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("error", "Invalid number format for price or capacity");
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            result.put("error", "Server error: " + e.getMessage());
        }

        response.getWriter().write(gson.toJson(result));
    }

    private void updateRoom(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Map<String, String> result = new HashMap<>();

        try {
            int roomId = Integer.parseInt(request.getParameter("roomId"));
            String roomNumber = request.getParameter("roomNumber");
            String roomTypeIdStr = request.getParameter("roomTypeId");
            String pricePerNightStr = request.getParameter("pricePerNight");
            String capacityStr = request.getParameter("capacity");
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            if (roomNumber == null || roomNumber.trim().isEmpty() ||
                    roomTypeIdStr == null || roomTypeIdStr.trim().isEmpty() ||
                    pricePerNightStr == null || pricePerNightStr.trim().isEmpty() ||
                    capacityStr == null || capacityStr.trim().isEmpty()) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "Mandatory fields are missing");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            double pricePerNight = Double.parseDouble(pricePerNightStr);
            int capacity = Integer.parseInt(capacityStr);
            int roomTypeId = Integer.parseInt(roomTypeIdStr);

            Room room = new Room();
            room.setRoomId(roomId);
            room.setRoomNumber(roomNumber);
            room.setRoomTypeId(roomTypeId);
            room.setPricePerNight(pricePerNight);
            room.setCapacity(capacity);
            room.setStatus(status != null ? status : "Available");
            room.setDescription(description);

            boolean success = roomService.updateRoom(room);

            if (success) {
                response.setStatus(HttpServletResponse.SC_OK);
                result.put("message", "Room updated successfully");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to update room");
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("error", "Invalid number format for ID, price or capacity");
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            result.put("error", "Server error: " + e.getMessage());
        }

        response.getWriter().write(gson.toJson(result));
    }
}
