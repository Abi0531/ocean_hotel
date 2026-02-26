package dao;

import model.RoomType;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomTypeDAO {
    private Connection conn;

    public RoomTypeDAO(Connection conn) {
        this.conn = conn;
    }

    public boolean addRoomType(RoomType roomType) throws SQLException {
        String sql = "INSERT INTO room_type (type_name, description) VALUES (?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, roomType.getTypeName());
            stmt.setString(2, roomType.getDescription());
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        }
    }

    public RoomType getRoomTypeById(int roomTypeId) throws SQLException {
        String sql = "SELECT * FROM room_type WHERE room_type_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, roomTypeId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new RoomType(
                        rs.getInt("room_type_id"),
                        rs.getString("type_name"),
                        rs.getString("description"));
            }
        }
        return null;
    }

    public List<RoomType> getAllRoomTypes() throws SQLException {
        List<RoomType> roomTypeList = new ArrayList<>();
        String sql = "SELECT * FROM room_type";
        try (Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                RoomType roomType = new RoomType(
                        rs.getInt("room_type_id"),
                        rs.getString("type_name"),
                        rs.getString("description"));
                roomTypeList.add(roomType);
            }
        }
        return roomTypeList;
    }

    public boolean updateRoomType(RoomType roomType) throws SQLException {
        String sql = "UPDATE room_type SET type_name=?, description=? WHERE room_type_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, roomType.getTypeName());
            stmt.setString(2, roomType.getDescription());
            stmt.setInt(3, roomType.getRoomTypeId());
            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    public boolean deleteRoomType(int roomTypeId) throws SQLException {
        String sql = "DELETE FROM room_type WHERE room_type_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, roomTypeId);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;
        }
    }
}
