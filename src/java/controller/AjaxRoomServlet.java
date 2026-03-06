package controller;

import dao.RoomDAO;
import model.Room;
import util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet(name = "AjaxRoomServlet", urlPatterns = { "/AjaxRoomServlet" })
public class AjaxRoomServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        if ("getAvailableRooms".equals(action)) {
            try {
                int typeId = Integer.parseInt(request.getParameter("typeId"));
                String checkInStr = request.getParameter("checkIn");
                String checkOutStr = request.getParameter("checkOut");

                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date checkIn = sdf.parse(checkInStr);
                Date checkOut = sdf.parse(checkOutStr);

                try (Connection conn = DBConnection.getDatabaseConnection()) {
                    RoomDAO roomDAO = new RoomDAO(conn);
                    List<Room> availableRooms = roomDAO.getAvailableRoomsByType(typeId, checkIn, checkOut);

                    // Manually build JSON string to avoid Gson dependency compilation error
                    StringBuilder jsonBuilder = new StringBuilder();
                    jsonBuilder.append("[");
                    for (int i = 0; i < availableRooms.size(); i++) {
                        Room room = availableRooms.get(i);
                        jsonBuilder.append("{\"roomId\":").append(room.getRoomId())
                                .append(",\"roomNumber\":\"").append(room.getRoomNumber()).append("\"}");
                        if (i < availableRooms.size() - 1) {
                            jsonBuilder.append(",");
                        }
                    }
                    jsonBuilder.append("]");

                    response.getWriter().write(jsonBuilder.toString());
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
            }
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\": \"Invalid action\"}");
        }
    }
}
