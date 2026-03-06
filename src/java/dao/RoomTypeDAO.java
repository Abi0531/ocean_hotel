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
        String sql = "INSERT INTO room_type (type_name, description, base_price, max_adults, max_children, bed_type, image_url, total_rooms) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, roomType.getTypeName());
            stmt.setString(2, roomType.getDescription());
            stmt.setDouble(3, roomType.getBasePrice());
            stmt.setInt(4, roomType.getMaxAdults());
            stmt.setInt(5, roomType.getMaxChildren());
            stmt.setString(6, roomType.getBedType());
            stmt.setString(7, roomType.getImageUrl());
            stmt.setInt(8, roomType.getTotalRooms());
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        }
    }

    public RoomType getRoomTypeById(int typeId) throws SQLException {
        String sql = "SELECT * FROM room_type WHERE type_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, typeId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new RoomType(
                        rs.getInt("type_id"),
                        rs.getString("type_name"),
                        rs.getString("description"),
                        rs.getDouble("base_price"),
                        rs.getInt("max_adults"),
                        rs.getInt("max_children"),
                        rs.getString("bed_type"),
                        rs.getString("image_url"),
                        rs.getInt("total_rooms"),
                        rs.getTimestamp("created_at"),
                        rs.getTimestamp("updated_at"));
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
                        rs.getInt("type_id"),
                        rs.getString("type_name"),
                        rs.getString("description"),
                        rs.getDouble("base_price"),
                        rs.getInt("max_adults"),
                        rs.getInt("max_children"),
                        rs.getString("bed_type"),
                        rs.getString("image_url"),
                        rs.getInt("total_rooms"),
                        rs.getTimestamp("created_at"),
                        rs.getTimestamp("updated_at"));
                roomTypeList.add(roomType);
            }
        }
        return roomTypeList;
    }

    public boolean updateRoomType(RoomType roomType) throws SQLException {
        String sql = "UPDATE room_type SET type_name=?, description=?, base_price=?, max_adults=?, max_children=?, bed_type=?, image_url=?, total_rooms=? WHERE type_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, roomType.getTypeName());
            stmt.setString(2, roomType.getDescription());
            stmt.setDouble(3, roomType.getBasePrice());
            stmt.setInt(4, roomType.getMaxAdults());
            stmt.setInt(5, roomType.getMaxChildren());
            stmt.setString(6, roomType.getBedType());
            stmt.setString(7, roomType.getImageUrl());
            stmt.setInt(8, roomType.getTotalRooms());
            stmt.setInt(9, roomType.getTypeId());
            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    public boolean deleteRoomType(int typeId) throws SQLException {
        String sql = "DELETE FROM room_type WHERE type_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, typeId);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;
        }
    }
}
