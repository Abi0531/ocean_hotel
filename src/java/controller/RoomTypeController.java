package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.RoomTypeDAO;
import model.RoomType;
import service.RoomTypeService;
import util.DBConnection;
import java.util.List;
import java.sql.Connection;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "RoomTypeController", urlPatterns = { "/RoomTypeController" })
public class RoomTypeController extends HttpServlet {

    private RoomTypeService roomTypeService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            RoomTypeDAO roomTypeDAO = new RoomTypeDAO(conn);
            roomTypeService = new RoomTypeService(roomTypeDAO);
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
                List<RoomType> roomTypeList = roomTypeService.getAllRoomTypes();
                response.getWriter().write(gson.toJson(roomTypeList));
                response.setStatus(HttpServletResponse.SC_OK);
                break;

            case "get":
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    RoomType roomType = roomTypeService.getRoomTypeById(id);
                    if (roomType != null) {
                        response.getWriter().write(gson.toJson(roomType));
                        response.setStatus(HttpServletResponse.SC_OK);
                    } else {
                        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                        Map<String, String> error = new HashMap<>();
                        error.put("error", "RoomType not found with id: " + id);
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
                    boolean deleted = roomTypeService.deleteRoomType(deleteId);

                    Map<String, String> result = new HashMap<>();
                    if (deleted) {
                        response.setStatus(HttpServletResponse.SC_OK);
                        result.put("message", "RoomType deleted successfully");
                    } else {
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        result.put("error", "Failed to delete roomtype");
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
                addRoomType(request, response);
                break;

            case "update":
                updateRoomType(request, response);
                break;

            default:
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Invalid Action: " + action);
                response.getWriter().write(gson.toJson(error));
        }
    }

    private void addRoomType(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Map<String, String> result = new HashMap<>();
        try {
            String typeName = request.getParameter("typeName");
            String description = request.getParameter("description");

            if (typeName == null || typeName.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "Mandatory fields are missing");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            RoomType roomType = new RoomType();
            roomType.setTypeName(typeName);
            roomType.setDescription(description);

            boolean success = roomTypeService.addRoomType(roomType);

            if (success) {
                response.setStatus(HttpServletResponse.SC_CREATED);
                result.put("message", "RoomType added successfully");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to add roomtype");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            result.put("error", "Server error: " + e.getMessage());
        }

        response.getWriter().write(gson.toJson(result));
    }

    private void updateRoomType(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Map<String, String> result = new HashMap<>();
        try {
            int roomTypeId = Integer.parseInt(request.getParameter("roomTypeId"));
            String typeName = request.getParameter("typeName");
            String description = request.getParameter("description");

            if (typeName == null || typeName.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "Mandatory fields are missing");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            RoomType roomType = new RoomType();
            roomType.setRoomTypeId(roomTypeId);
            roomType.setTypeName(typeName);
            roomType.setDescription(description);

            boolean success = roomTypeService.updateRoomType(roomType);

            if (success) {
                response.setStatus(HttpServletResponse.SC_OK);
                result.put("message", "RoomType updated successfully");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to update roomtype");
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("error", "Invalid number format for ID");
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            result.put("error", "Server error: " + e.getMessage());
        }

        response.getWriter().write(gson.toJson(result));
    }
}
