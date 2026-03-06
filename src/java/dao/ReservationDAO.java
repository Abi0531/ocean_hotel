package dao;

import model.Reservation;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {
    private Connection conn;

    public ReservationDAO(Connection conn) {
        this.conn = conn;
    }

    public int addReservation(Reservation r) throws SQLException {
        String sql = "INSERT INTO reservation (booking_ref, customer_id, guest_first_name, guest_last_name, guest_email, "
                +
                "guest_phone, guest_country, check_in_date, check_out_date, num_guests, num_nights, room_type_id, " +
                "total_room_rate, add_ons, add_ons_cost, total_amount, special_requests, status, email_token) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, r.getBookingRef());
            if (r.getCustomerId() != null) {
                stmt.setInt(2, r.getCustomerId());
            } else {
                stmt.setNull(2, java.sql.Types.INTEGER);
            }
            stmt.setString(3, r.getGuestFirstName());
            stmt.setString(4, r.getGuestLastName());
            stmt.setString(5, r.getGuestEmail());
            stmt.setString(6, r.getGuestPhone());
            stmt.setString(7, r.getGuestCountry());
            stmt.setDate(8, r.getCheckInDate());
            stmt.setDate(9, r.getCheckOutDate());
            stmt.setInt(10, r.getNumGuests());
            stmt.setInt(11, r.getNumNights());
            stmt.setInt(12, r.getRoomTypeId());
            stmt.setBigDecimal(13, r.getTotalRoomRate());
            stmt.setString(14, r.getAddOns());
            stmt.setBigDecimal(15, r.getAddOnsCost());
            stmt.setBigDecimal(16, r.getTotalAmount());
            stmt.setString(17, r.getSpecialRequests());
            stmt.setString(18, r.getStatus());
            stmt.setString(19, r.getEmailToken());

            int affectedRows = stmt.executeUpdate();
            if (affectedRows == 0) {
                throw new SQLException("Creating reservation failed, no rows affected.");
            }

            try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                } else {
                    throw new SQLException("Creating reservation failed, no ID obtained.");
                }
            }
        }
    }

    public void addReservationRooms(int reservationId, List<Integer> roomIds) throws SQLException {
        String sql = "INSERT INTO reservation_room (reservation_id, room_id) VALUES (?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            for (Integer roomId : roomIds) {
                stmt.setInt(1, reservationId);
                stmt.setInt(2, roomId);
                stmt.addBatch();
            }
            stmt.executeBatch();
        }
    }

    public Reservation getReservationById(int reservationId) throws SQLException {
        String sql = "SELECT r.*, rt.type_name FROM reservation r " +
                "LEFT JOIN room_type rt ON r.room_type_id = rt.type_id " +
                "WHERE r.reservation_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, reservationId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToReservation(rs);
            }
        }
        return null;
    }

    public Reservation getReservationByRef(String bookingRef) throws SQLException {
        String sql = "SELECT r.*, rt.type_name FROM reservation r " +
                "LEFT JOIN room_type rt ON r.room_type_id = rt.type_id " +
                "WHERE r.booking_ref = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, bookingRef);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToReservation(rs);
            }
        }
        return null;
    }

    public Reservation getReservationByToken(String token) throws SQLException {
        String sql = "SELECT r.*, rt.type_name FROM reservation r " +
                "LEFT JOIN room_type rt ON r.room_type_id = rt.type_id " +
                "WHERE r.email_token = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, token);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToReservation(rs);
            }
        }
        return null;
    }

    public List<Reservation> getAllReservations() throws SQLException {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, rt.type_name FROM reservation r " +
                "LEFT JOIN room_type rt ON r.room_type_id = rt.type_id " +
                "ORDER BY r.created_at DESC";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToReservation(rs));
            }
        }
        return list;
    }

    public List<Reservation> getReservationsByCustomer(int customerId) throws SQLException {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, rt.type_name FROM reservation r " +
                "LEFT JOIN room_type rt ON r.room_type_id = rt.type_id " +
                "WHERE r.customer_id = ? ORDER BY r.created_at DESC";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, customerId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToReservation(rs));
            }
        }
        return list;
    }

    public List<Integer> getRoomIdsByReservationId(int reservationId) throws SQLException {
        List<Integer> roomIds = new ArrayList<>();
        String sql = "SELECT room_id FROM reservation_room WHERE reservation_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, reservationId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                roomIds.add(rs.getInt("room_id"));
            }
        }
        return roomIds;
    }

    public void updateReservationStatus(int reservationId, String status) throws SQLException {
        String sql = "UPDATE reservation SET status = ? WHERE reservation_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, reservationId);
            stmt.executeUpdate();
        }
    }

    public void deleteReservation(int reservationId) throws SQLException {
        // Delete from reservation_room first due to FK
        deleteReservationRooms(reservationId);

        String sql = "DELETE FROM reservation WHERE reservation_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, reservationId);
            stmt.executeUpdate();
        }
    }

    private void deleteReservationRooms(int reservationId) throws SQLException {
        String sql = "DELETE FROM reservation_room WHERE reservation_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, reservationId);
            stmt.executeUpdate();
        }
    }

    private Reservation mapResultSetToReservation(ResultSet rs) throws SQLException {
        Reservation r = new Reservation();
        r.setReservationId(rs.getInt("reservation_id"));
        r.setBookingRef(rs.getString("booking_ref"));
        int customerId = rs.getInt("customer_id");
        if (!rs.wasNull()) {
            r.setCustomerId(customerId);
        }
        r.setGuestFirstName(rs.getString("guest_first_name"));
        r.setGuestLastName(rs.getString("guest_last_name"));
        r.setGuestEmail(rs.getString("guest_email"));
        r.setGuestPhone(rs.getString("guest_phone"));
        r.setGuestCountry(rs.getString("guest_country"));
        r.setCheckInDate(rs.getDate("check_in_date"));
        r.setCheckOutDate(rs.getDate("check_out_date"));
        r.setNumGuests(rs.getInt("num_guests"));
        r.setNumNights(rs.getInt("num_nights"));
        r.setRoomTypeId(rs.getInt("room_type_id"));
        r.setRoomTypeName(rs.getString("type_name")); // from join
        r.setTotalRoomRate(rs.getBigDecimal("total_room_rate"));
        r.setAddOns(rs.getString("add_ons"));
        r.setAddOnsCost(rs.getBigDecimal("add_ons_cost"));
        r.setTotalAmount(rs.getBigDecimal("total_amount"));
        r.setSpecialRequests(rs.getString("special_requests"));
        r.setStatus(rs.getString("status"));
        r.setEmailToken(rs.getString("email_token"));
        r.setCreatedAt(rs.getTimestamp("created_at"));
        r.setUpdatedAt(rs.getTimestamp("updated_at"));
        return r;
    }
}
