package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DashboardDAO {
    private Connection conn;

    public DashboardDAO(Connection conn) {
        this.conn = conn;
    }

    public int getAvailableRoomsCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM room WHERE status = 'Available' AND is_active = 1";
        try (PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int getTodayBookingsCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM booking WHERE DATE(created_at) = CURDATE()";
        try (PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int getTotalCustomerCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM customer";
        try (PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int getNewMessagesCount() throws SQLException {
        // Assuming messages from last 24 hours are "new" since there's no is_read
        // column
        String sql = "SELECT COUNT(*) FROM contact_message WHERE created_at >= DATE_SUB(NOW(), INTERVAL 24 HOUR)";
        try (PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public List<Map<String, Object>> getRecentActivities() throws SQLException {
        List<Map<String, Object>> activities = new ArrayList<>();

        // Get 5 most recent bookings
        String bookingSql = "SELECT 'Booking' as type, booking_ref as detail, " +
                "CONCAT(guest_first_name, ' ', guest_last_name) as user, " +
                "created_at, status FROM booking ORDER BY created_at DESC LIMIT 5";

        // Get 5 most recent contact messages
        String messageSql = "SELECT 'Message' as type, subject as detail, " +
                "CONCAT(first_name, ' ', last_name) as user, " +
                "created_at, 'Received' as status FROM contact_message ORDER BY created_at DESC LIMIT 5";

        try (PreparedStatement stmt = conn.prepareStatement(bookingSql);
                ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> activity = new HashMap<>();
                activity.put("action", "New Booking #" + rs.getString("detail"));
                activity.put("user", rs.getString("user"));
                activity.put("timestamp", rs.getTimestamp("created_at"));
                activity.put("status", rs.getString("status"));
                activity.put("type", "booking");
                activities.add(activity);
            }
        }

        try (PreparedStatement stmt = conn.prepareStatement(messageSql);
                ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> activity = new HashMap<>();
                activity.put("action", "Contact Msg: " + rs.getString("detail"));
                activity.put("user", rs.getString("user"));
                activity.put("timestamp", rs.getTimestamp("created_at"));
                activity.put("status", rs.getString("status"));
                activity.put("type", "message");
                activities.add(activity);
            }
        }

        // Sort by timestamp descending
        activities.sort((a, b) -> ((Timestamp) b.get("timestamp")).compareTo((Timestamp) a.get("timestamp")));

        // Return top 5
        if (activities.size() > 5) {
            return activities.subList(0, 5);
        }
        return activities;
    }
}
