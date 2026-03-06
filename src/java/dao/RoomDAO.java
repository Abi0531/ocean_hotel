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
        String sql = "INSERT INTO room (room_number, type_id, floor_number, status, is_active) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, room.getRoomNumber());
            stmt.setInt(2, room.getTypeId());
            stmt.setInt(3, room.getFloorNumber());
            stmt.setString(4, room.getStatus());
            stmt.setBoolean(5, room.isActive());
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        }
    }

    // Get room by ID
    public Room getRoomById(int roomId) throws SQLException {
        String sql = "SELECT r.*, rt.type_name FROM room r LEFT JOIN room_type rt ON r.type_id = rt.type_id WHERE r.room_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, roomId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new Room(
                        rs.getInt("room_id"),
                        rs.getString("room_number"),
                        rs.getInt("type_id"),
                        rs.getString("type_name"),
                        rs.getInt("floor_number"),
                        rs.getString("status"),
                        rs.getBoolean("is_active"),
                        rs.getTimestamp("created_at"),
                        rs.getTimestamp("updated_at"));
            }
        }
        return null;
    }

    // Get all rooms
    public List<Room> getAllRooms() throws SQLException {
        List<Room> roomList = new ArrayList<>();
        String sql = "SELECT r.*, rt.type_name FROM room r LEFT JOIN room_type rt ON r.type_id = rt.type_id";
        try (Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Room room = new Room(
                        rs.getInt("room_id"),
                        rs.getString("room_number"),
                        rs.getInt("type_id"),
                        rs.getString("type_name"),
                        rs.getInt("floor_number"),
                        rs.getString("status"),
                        rs.getBoolean("is_active"),
                        rs.getTimestamp("created_at"),
                        rs.getTimestamp("updated_at"));
                roomList.add(room);
            }
        }
        return roomList;
    }

    // Update room
    public boolean updateRoom(Room room) throws SQLException {
        String sql = "UPDATE room SET room_number=?, type_id=?, floor_number=?, status=?, is_active=? WHERE room_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, room.getRoomNumber());
            stmt.setInt(2, room.getTypeId());
            stmt.setInt(3, room.getFloorNumber());
            stmt.setString(4, room.getStatus());
            stmt.setBoolean(5, room.isActive());
            stmt.setInt(6, room.getRoomId());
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
        String sql = "SELECT r.*, rt.type_name FROM room r LEFT JOIN room_type rt ON r.type_id = rt.type_id WHERE r.room_number = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, roomNumber);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setRoomNumber(rs.getString("room_number"));
                room.setTypeId(rs.getInt("type_id"));
                room.setTypeName(rs.getString("type_name"));
                room.setFloorNumber(rs.getInt("floor_number"));
                room.setStatus(rs.getString("status"));
                room.setActive(rs.getBoolean("is_active"));
                room.setCreatedAt(rs.getTimestamp("created_at"));
                room.setUpdatedAt(rs.getTimestamp("updated_at"));
                return room;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Room> getAvailableRoomsByType(int typeId, java.util.Date checkIn, java.util.Date checkOut)
            throws SQLException {
        List<Room> availableRooms = new ArrayList<>();
        // Query logic: A room is available if it matches the type, is active, is NOT
        // under maintenance,
        // and does NOT have an overlapping reservation in the reservation_room table.
        String sql = "SELECT r.* FROM room r " +
                "WHERE r.type_id = ? AND r.status = 'Available' " +
                "AND r.room_id NOT IN (" +
                "    SELECT rr.room_id FROM reservation_room rr " +
                "    JOIN reservation res ON rr.reservation_id = res.reservation_id " +
                "    WHERE res.status != 'Cancelled' " +
                "    AND (? < res.check_out_date AND ? > res.check_in_date)" +
                ")";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, typeId);
            stmt.setDate(2, new java.sql.Date(checkIn.getTime()));
            stmt.setDate(3, new java.sql.Date(checkOut.getTime()));
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setRoomNumber(rs.getString("room_number"));
                room.setTypeId(rs.getInt("type_id"));
                // Note: Room model has floorNumber and isActive which are NOT in this schema
                room.setStatus(rs.getString("status"));
                availableRooms.add(room);
            }
        }
        return availableRooms;
    }

    public boolean updateRoomStatus(int roomId, String newStatus) throws SQLException {
        String sql = "UPDATE room SET status = ? WHERE room_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, newStatus);
            stmt.setInt(2, roomId);
            return stmt.executeUpdate() > 0;
        }
    }

    public List<Room> getRoomsByBookingId(int bookingId) throws SQLException {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT r.*, rt.type_name FROM room r " +
                "JOIN booking_room br ON r.room_id = br.room_id " +
                "JOIN room_type rt ON r.type_id = rt.type_id " +
                "WHERE br.booking_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookingId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setRoomNumber(rs.getString("room_number"));
                room.setTypeId(rs.getInt("type_id"));
                room.setTypeName(rs.getString("type_name"));
                room.setFloorNumber(rs.getInt("floor_number"));
                room.setStatus(rs.getString("status"));
                rooms.add(room);
            }
        }
        return rooms;
    }
}