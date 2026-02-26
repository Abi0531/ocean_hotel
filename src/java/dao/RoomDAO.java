package dao;

import model.Room;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {
    private Connection conn;

    public RoomDAO(Connection conn) {
        this.conn = conn;
    }

    // Add new room
    public boolean addRoom(Room room) throws SQLException {
        String sql = "INSERT INTO room (room_number, room_type_id, price_per_night, capacity, status, description) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, room.getRoomNumber());
            stmt.setInt(2, room.getRoomTypeId());
            stmt.setDouble(3, room.getPricePerNight());
            stmt.setInt(4, room.getCapacity());
            stmt.setString(5, room.getStatus());
            stmt.setString(6, room.getDescription());
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        }
    }

    // Get room by ID
    public Room getRoomById(int roomId) throws SQLException {
        String sql = "SELECT r.*, rt.type_name FROM room r LEFT JOIN room_type rt ON r.room_type_id = rt.room_type_id WHERE r.room_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, roomId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new Room(
                        rs.getInt("room_id"),
                        rs.getString("room_number"),
                        rs.getInt("room_type_id"),
                        rs.getString("type_name"),
                        rs.getDouble("price_per_night"),
                        rs.getInt("capacity"),
                        rs.getString("status"),
                        rs.getString("description"),
                        rs.getTimestamp("created_at"));
            }
        }
        return null;
    }

    // Get all rooms
    public List<Room> getAllRooms() throws SQLException {
        List<Room> roomList = new ArrayList<>();
        String sql = "SELECT r.*, rt.type_name FROM room r LEFT JOIN room_type rt ON r.room_type_id = rt.room_type_id";
        try (Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Room room = new Room(
                        rs.getInt("room_id"),
                        rs.getString("room_number"),
                        rs.getInt("room_type_id"),
                        rs.getString("type_name"),
                        rs.getDouble("price_per_night"),
                        rs.getInt("capacity"),
                        rs.getString("status"),
                        rs.getString("description"),
                        rs.getTimestamp("created_at"));
                roomList.add(room);
            }
        }
        return roomList;
    }

    // Update room
    public boolean updateRoom(Room room) throws SQLException {
        String sql = "UPDATE room SET room_number=?, room_type_id=?, price_per_night=?, capacity=?, status=?, description=? WHERE room_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, room.getRoomNumber());
            stmt.setInt(2, room.getRoomTypeId());
            stmt.setDouble(3, room.getPricePerNight());
            stmt.setInt(4, room.getCapacity());
            stmt.setString(5, room.getStatus());
            stmt.setString(6, room.getDescription());
            stmt.setInt(7, room.getRoomId());
            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    // Delete room
    public boolean deleteRoom(int roomId) throws SQLException {
        String sql = "DELETE FROM room WHERE room_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, roomId);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;
        }
    }

    public Room getRoomByNumber(String roomNumber) {
        String sql = "SELECT r.*, rt.type_name FROM room r LEFT JOIN room_type rt ON r.room_type_id = rt.room_type_id WHERE r.room_number = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, roomNumber);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setRoomNumber(rs.getString("room_number"));
                room.setRoomTypeId(rs.getInt("room_type_id"));
                room.setRoomTypeName(rs.getString("type_name"));
                room.setPricePerNight(rs.getDouble("price_per_night"));
                room.setCapacity(rs.getInt("capacity"));
                room.setStatus(rs.getString("status"));
                room.setDescription(rs.getString("description"));
                room.setCreatedAt(rs.getTimestamp("created_at"));
                return room;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
