package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Booking;
import model.Reservation;

public class BookingDAO {
    private Connection conn;

    public BookingDAO(Connection conn) {
        this.conn = conn;
    }

    public int createBookingFromReservation(Reservation res, String status) throws SQLException {
        String sql = "INSERT INTO booking (booking_ref, customer_id, guest_first_name, guest_last_name, guest_email, guest_phone, check_in_date, check_out_date, num_guests, num_nights, total_amount, status, reservation_id) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, res.getBookingRef());
            if (res.getCustomerId() != null)
                stmt.setInt(2, res.getCustomerId());
            else
                stmt.setNull(2, java.sql.Types.INTEGER);
            stmt.setString(3, res.getGuestFirstName());
            stmt.setString(4, res.getGuestLastName());
            stmt.setString(5, res.getGuestEmail());
            stmt.setString(6, res.getGuestPhone());
            stmt.setDate(7, res.getCheckInDate());
            stmt.setDate(8, res.getCheckOutDate());
            stmt.setInt(9, res.getNumGuests());
            stmt.setInt(10, res.getNumNights());
            stmt.setBigDecimal(11, res.getTotalAmount());
            stmt.setString(12, status);
            stmt.setInt(13, res.getReservationId());

            int affectedRows = stmt.executeUpdate();
            if (affectedRows == 0)
                throw new SQLException("Creating booking failed, no rows affected.");

            try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                } else {
                    throw new SQLException("Creating booking failed, no ID obtained.");
                }
            }
        }
    }

    public void addBookingRooms(int bookingId, List<Integer> roomIds) throws SQLException {
        String sql = "INSERT INTO booking_room (booking_id, room_id) VALUES (?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            for (Integer roomId : roomIds) {
                stmt.setInt(1, bookingId);
                stmt.setInt(2, roomId);
                stmt.addBatch();
            }
            stmt.executeBatch();
        }
    }

    public void updateBookingStatus(int bookingId, String status) throws SQLException {
        String sql = "UPDATE booking SET status = ? WHERE booking_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, bookingId);
            stmt.executeUpdate();
        }
    }

    public List<Booking> getAllBookings() throws SQLException {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, res.guest_country, rt.type_name AS room_type_name, res.total_room_rate, res.add_ons_cost, res.add_ons "
                +
                "FROM booking b " +
                "LEFT JOIN reservation res ON b.reservation_id = res.reservation_id " +
                "LEFT JOIN room_type rt ON res.room_type_id = rt.type_id " +
                "ORDER BY b.created_at DESC";
        try (Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapResultSetToBooking(rs));
            }
        }
        return list;
    }

    public Booking getBookingById(int bookingId) throws SQLException {
        String sql = "SELECT b.*, res.guest_country, rt.type_name AS room_type_name, res.total_room_rate, res.add_ons_cost, res.add_ons "
                +
                "FROM booking b " +
                "LEFT JOIN reservation res ON b.reservation_id = res.reservation_id " +
                "LEFT JOIN room_type rt ON res.room_type_id = rt.type_id " +
                "WHERE b.booking_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookingId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToBooking(rs);
                }
            }
        }
        return null;
    }

    public boolean deleteBooking(int bookingId) throws SQLException {
        // First delete associated rooms to avoid FK issues
        String deleteRoomsSql = "DELETE FROM booking_room WHERE booking_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(deleteRoomsSql)) {
            stmt.setInt(1, bookingId);
            stmt.executeUpdate();
        }

        String sql = "DELETE FROM booking WHERE booking_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookingId);
            return stmt.executeUpdate() > 0;
        }
    }

    private Booking mapResultSetToBooking(ResultSet rs) throws SQLException {
        Booking booking = new Booking();
        booking.setBookingId(rs.getInt("booking_id"));
        booking.setBookingRef(rs.getString("booking_ref"));
        booking.setCustomerId((Integer) rs.getObject("customer_id"));
        booking.setGuestFirstName(rs.getString("guest_first_name"));
        booking.setGuestLastName(rs.getString("guest_last_name"));
        booking.setGuestEmail(rs.getString("guest_email"));
        booking.setGuestPhone(rs.getString("guest_phone"));
        booking.setCheckInDate(rs.getDate("check_in_date"));
        booking.setCheckOutDate(rs.getDate("check_out_date"));
        booking.setNumGuests(rs.getInt("num_guests"));
        booking.setNumNights(rs.getInt("num_nights"));
        booking.setTotalAmount(rs.getBigDecimal("total_amount"));
        booking.setStatus(rs.getString("status"));
        booking.setReservationId(rs.getInt("reservation_id"));
        booking.setCreatedAt(rs.getTimestamp("created_at"));

        // Map transitory fields if present in result set
        try {
            booking.setGuestCountry(rs.getString("guest_country"));
            booking.setRoomTypeName(rs.getString("room_type_name"));
            booking.setTotalRoomRate(rs.getBigDecimal("total_room_rate"));
            booking.setAddOnsCost(rs.getBigDecimal("add_ons_cost"));
            booking.setAddOns(rs.getString("add_ons"));
        } catch (SQLException e) {
            // Field might not be in result set for some queries, ignore
        }

        return booking;
    }
}
