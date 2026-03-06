/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import model.Staff;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StaffDAO {
    private Connection conn;

    public StaffDAO(Connection conn) {
        this.conn = conn;
    }

    // Add new staff
    public boolean addStaff(Staff staff) throws SQLException {
        String sql = "INSERT INTO staff (name, email, email_verified_at, password, image, role_id, two_factor_secret, two_factor_recovery_codes, photo, profile_photo_path, status, remember_token, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, staff.getName());
            stmt.setString(2, staff.getEmail());
            stmt.setTimestamp(3, staff.getEmailVerifiedAt());
            stmt.setString(4, staff.getPassword());
            stmt.setString(5, staff.getImage());
            stmt.setInt(6, staff.getRoleId());
            stmt.setString(7, staff.getTwoFactorSecret());
            stmt.setString(8, staff.getTwoFactorRecoveryCodes());
            stmt.setString(9, staff.getPhoto());
            stmt.setString(10, staff.getProfilePhotoPath());
            stmt.setString(11, staff.getStatus() != null ? staff.getStatus() : "ACTIVE");
            stmt.setString(12, staff.getRememberToken());
            stmt.setTimestamp(13,
                    staff.getCreatedAt() != null ? staff.getCreatedAt() : new Timestamp(System.currentTimeMillis()));
            stmt.setTimestamp(14,
                    staff.getUpdatedAt() != null ? staff.getUpdatedAt() : new Timestamp(System.currentTimeMillis()));
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        }
    }

    // Get staff by ID
    public Staff getStaffById(int staffId) throws SQLException {
        String sql = "SELECT * FROM staff WHERE staff_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, staffId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToStaff(rs);
            }
        }
        return null;
    }

    // Get all staff
    public List<Staff> getAllStaff() throws SQLException {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT * FROM staff";
        try (Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                staffList.add(mapResultSetToStaff(rs));
            }
        }
        return staffList;
    }

    // Update staff
    public boolean updateStaff(Staff staff) throws SQLException {
        String sql = "UPDATE staff SET name=?, email=?, email_verified_at=?, password=?, image=?, role_id=?, two_factor_secret=?, two_factor_recovery_codes=?, photo=?, profile_photo_path=?, status=?, remember_token=?, updated_at=? WHERE staff_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, staff.getName());
            stmt.setString(2, staff.getEmail());
            stmt.setTimestamp(3, staff.getEmailVerifiedAt());
            stmt.setString(4, staff.getPassword());
            stmt.setString(5, staff.getImage());
            stmt.setInt(6, staff.getRoleId());
            stmt.setString(7, staff.getTwoFactorSecret());
            stmt.setString(8, staff.getTwoFactorRecoveryCodes());
            stmt.setString(9, staff.getPhoto());
            stmt.setString(10, staff.getProfilePhotoPath());
            stmt.setString(11, staff.getStatus());
            stmt.setString(12, staff.getRememberToken());
            stmt.setTimestamp(13, new Timestamp(System.currentTimeMillis()));
            stmt.setInt(14, staff.getStaffId());
            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    // Delete staff
    public boolean deleteStaff(int staffId) throws SQLException {
        String sql = "DELETE FROM staff WHERE staff_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, staffId);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;
        }
    }

    public Staff getStaffByEmail(String email) {
        String sql = "SELECT * FROM staff WHERE email = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToStaff(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Helper method to map ResultSet to Staff model
    private Staff mapResultSetToStaff(ResultSet rs) throws SQLException {
        return new Staff(
                rs.getInt("staff_id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getTimestamp("email_verified_at"),
                rs.getString("password"),
                rs.getString("image"),
                rs.getInt("role_id"),
                rs.getString("two_factor_secret"),
                rs.getString("two_factor_recovery_codes"),
                rs.getString("photo"),
                rs.getString("profile_photo_path"),
                rs.getString("status"),
                rs.getString("remember_token"),
                rs.getTimestamp("created_at"),
                rs.getTimestamp("updated_at"));
    }
}
