package controller;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import dao.RoomDAO;
import dao.RoomTypeDAO;
import model.Room;
import model.RoomType;
import service.RoomTypeService;
import util.DBConnection;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "RoomTypeController", urlPatterns = { "/RoomTypeController" })
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class RoomTypeController extends HttpServlet {

    private RoomTypeService roomTypeService;
    private Gson gson;
    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            conn = DBConnection.getDatabaseConnection();
            RoomTypeDAO roomTypeDAO = new RoomTypeDAO(conn);
            roomTypeService = new RoomTypeService(roomTypeDAO);
            gson = new Gson();
        } catch (Exception e) {
            throw new ServletException("Database Connection Failed", e);
        }
    }

    /** Get the typeId of a just-inserted room_type by name */
    private int getNewRoomTypeId(String typeName) {
        String sql = "SELECT type_id FROM room_type WHERE type_name = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, typeName);
            ResultSet rs = stmt.executeQuery();
            if (rs.next())
                return rs.getInt("type_id");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    /** Auto-create individual room records for a given room type */
    private void autoCreateRooms(int typeId, int floorNumber, int totalRooms) {
        RoomDAO roomDAO = new RoomDAO(conn);
        for (int i = 1; i <= totalRooms; i++) {
            String roomNumber = floorNumber + String.format("%02d", i);
            if (roomDAO.getRoomByNumber(roomNumber) != null)
                continue; // skip duplicates
            Room room = new Room();
            room.setRoomNumber(roomNumber);
            room.setTypeId(typeId);
            room.setFloorNumber(floorNumber);
            room.setStatus("Available");
            room.setActive(true);
            try {
                roomDAO.addRoom(room);
            } catch (Exception e) {
                e.printStackTrace();
            }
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

    // Helper to extract file extension
    private String getFileExtension(String filename) {
        if (filename == null)
            return "";
        int dotIndex = filename.lastIndexOf(".");
        return (dotIndex == -1) ? "" : filename.substring(dotIndex);
    }

    // Helper to save uploaded file
    private String saveUploadedFile(HttpServletRequest request, Part filePart) throws IOException {
        if (filePart == null || filePart.getSize() == 0) {
            return null; // No file was uploaded
        }

        // 1. Path to the running Tomcat build directory
        String contextPath = getServletContext().getRealPath("/");
        if (contextPath == null) {
            // Fallback if getRealPath is not supported by the container
            contextPath = new File(".").getAbsolutePath();
        }

        String runtimeUploadPath = contextPath + File.separator + "images" + File.separator + "rooms";
        File runtimeDir = new File(runtimeUploadPath);
        if (!runtimeDir.exists()) {
            runtimeDir.mkdirs();
        }

        // 2. Path to the NetBeans source project folder (to persist across clean/build)
        // Usually, getRealPath("/") points to: ...\build\web\
        // We want to save to: ...\web\images\rooms\
        String permanentUploadPath = contextPath.replace("build" + File.separator + "web", "web")
                + File.separator + "images" + File.separator + "rooms";
        File permanentDir = new File(permanentUploadPath);
        if (!permanentDir.exists()) {
            permanentDir.mkdirs();
        }

        String submittedFileName = filePart.getSubmittedFileName();
        String uniqueFileName = UUID.randomUUID().toString() + getFileExtension(submittedFileName);

        Path runtimeFilePath = Paths.get(runtimeUploadPath, uniqueFileName);
        Path permanentFilePath = Paths.get(permanentUploadPath, uniqueFileName);

        try (InputStream input = filePart.getInputStream()) {
            // Write to permanent source directory first
            Files.copy(input, permanentFilePath, StandardCopyOption.REPLACE_EXISTING);

            // Then copy from permanent to runtime directory
            Files.copy(permanentFilePath, runtimeFilePath, StandardCopyOption.REPLACE_EXISTING);
        }

        return "images/rooms/" + uniqueFileName;
    }

    private void addRoomType(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Map<String, String> result = new HashMap<>();
        try {
            String typeName = request.getParameter("typeName");
            String description = request.getParameter("description");
            String basePriceStr = request.getParameter("basePrice");
            String maxAdultsStr = request.getParameter("maxAdults");
            String maxChildrenStr = request.getParameter("maxChildren");
            String bedType = request.getParameter("bedType");
            String totalRoomsStr = request.getParameter("totalRooms");

            // Handle file upload
            Part filePart = null;
            try {
                filePart = request.getPart("imageFile");
            } catch (Exception e) {
                // Ignore, part might be missing
            }

            String imageUrl = saveUploadedFile(request, filePart);

            if (typeName == null || typeName.trim().isEmpty() || basePriceStr == null || maxAdultsStr == null
                    || imageUrl == null || imageUrl.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "Mandatory fields, including Room Image, are missing");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            double basePrice = Double.parseDouble(basePriceStr);
            int maxAdults = Integer.parseInt(maxAdultsStr);
            int maxChildren = (maxChildrenStr != null && !maxChildrenStr.isEmpty()) ? Integer.parseInt(maxChildrenStr)
                    : 0;
            int totalRooms = (totalRoomsStr != null && !totalRoomsStr.isEmpty()) ? Integer.parseInt(totalRoomsStr) : 0;
            String floorNumberStr = request.getParameter("floorNumber");
            int floorNumber = (floorNumberStr != null && !floorNumberStr.isEmpty()) ? Integer.parseInt(floorNumberStr)
                    : 1;

            RoomType roomType = new RoomType();
            roomType.setTypeName(typeName);
            roomType.setDescription(description);
            roomType.setBasePrice(basePrice);
            roomType.setMaxAdults(maxAdults);
            roomType.setMaxChildren(maxChildren);
            roomType.setBedType(bedType);
            roomType.setImageUrl(imageUrl);
            roomType.setTotalRooms(totalRooms);

            boolean success = roomTypeService.addRoomType(roomType);

            if (success) {
                response.setStatus(HttpServletResponse.SC_CREATED);
                result.put("message", "RoomType added successfully");
                // Auto-create individual room records on the specified floor
                if (totalRooms > 0) {
                    int newTypeId = getNewRoomTypeId(typeName);
                    if (newTypeId > 0) {
                        autoCreateRooms(newTypeId, floorNumber, totalRooms);
                    }
                }
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to add roomtype");
            }
        } catch (Exception e) {
            // Check if it's a wrapped SQL Exception with duplicate entry error code (MySQL:
            // 1062)
            if (e.getMessage() != null && e.getMessage().contains("Duplicate entry")) {
                response.setStatus(HttpServletResponse.SC_CONFLICT);
                result.put("error", "Room Type Name already exists. Please choose a unique name.");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Server error: " + e.getMessage());
            }
        }

        response.getWriter().write(gson.toJson(result));
    }

    private void updateRoomType(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Map<String, String> result = new HashMap<>();
        try {
            int typeId = Integer.parseInt(request.getParameter("typeId"));
            String typeName = request.getParameter("typeName");
            String description = request.getParameter("description");
            String basePriceStr = request.getParameter("basePrice");
            String maxAdultsStr = request.getParameter("maxAdults");
            String maxChildrenStr = request.getParameter("maxChildren");
            String bedType = request.getParameter("bedType");
            String totalRoomsStr = request.getParameter("totalRooms");

            // Handle file upload
            Part filePart = null;
            try {
                filePart = request.getPart("imageFile");
            } catch (Exception e) {
                // Ignore
            }

            String imageUrl = saveUploadedFile(request, filePart);

            // If no new image was uploaded, fallback to existing image
            if (imageUrl == null || imageUrl.trim().isEmpty()) {
                imageUrl = request.getParameter("existingImageUrl");
            }

            if (typeName == null || typeName.trim().isEmpty() || basePriceStr == null || maxAdultsStr == null
                    || imageUrl == null || imageUrl.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "Mandatory fields or Image are missing");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            double basePrice = Double.parseDouble(basePriceStr);
            int maxAdults = Integer.parseInt(maxAdultsStr);
            int maxChildren = (maxChildrenStr != null && !maxChildrenStr.isEmpty()) ? Integer.parseInt(maxChildrenStr)
                    : 0;
            int totalRooms = (totalRoomsStr != null && !totalRoomsStr.isEmpty()) ? Integer.parseInt(totalRoomsStr) : 0;

            RoomType roomType = new RoomType();
            roomType.setTypeId(typeId);
            roomType.setTypeName(typeName);
            roomType.setDescription(description);
            roomType.setBasePrice(basePrice);
            roomType.setMaxAdults(maxAdults);
            roomType.setMaxChildren(maxChildren);
            roomType.setBedType(bedType);
            roomType.setImageUrl(imageUrl);
            roomType.setTotalRooms(totalRooms);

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
            result.put("error", "Invalid number format for ID or related fields");
        } catch (Exception e) {
            // Check if it's a wrapped SQL Exception with duplicate entry error code (MySQL:
            // 1062)
            if (e.getMessage() != null && e.getMessage().contains("Duplicate entry")) {
                response.setStatus(HttpServletResponse.SC_CONFLICT);
                result.put("error", "Room Type Name already exists. Please choose a unique name.");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Server error: " + e.getMessage());
            }
        }

        response.getWriter().write(gson.toJson(result));
    }
}
