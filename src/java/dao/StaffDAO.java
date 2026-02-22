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
        String sql = "INSERT INTO staff (username, password, full_name, role_id) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, staff.getUsername());
            stmt.setString(2, staff.getPassword());
            stmt.setString(3, staff.getFullName());
            stmt.setInt(4, staff.getRoleId());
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
                return new Staff(
                    rs.getInt("staff_id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("full_name"),
                    rs.getInt("role_id"),
                    rs.getTimestamp("created_at")
                );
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
                Staff staff = new Staff(
                    rs.getInt("staff_id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("full_name"),
                    rs.getInt("role_id"),
                    rs.getTimestamp("created_at")
                );
                staffList.add(staff);
            }
        }
        return staffList;
    }

    // Update staff
    public boolean updateStaff(Staff staff) throws SQLException {
        String sql = "UPDATE staff SET username=?, password=?, full_name=?, role_id=? WHERE staff_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, staff.getUsername());
            stmt.setString(2, staff.getPassword());
            stmt.setString(3, staff.getFullName());
            stmt.setInt(4, staff.getRoleId());
            stmt.setInt(5, staff.getStaffId());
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
    
    public Staff getStaffByUsername(String username) {
        String sql = "SELECT * FROM staff WHERE username = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Staff staff = new Staff();
                staff.setStaffId(rs.getInt("staff_id"));
                staff.setUsername(rs.getString("username"));
                staff.setPassword(rs.getString("password"));
                staff.setFullName(rs.getString("full_name"));
                staff.setRoleId(rs.getInt("role_id"));
                staff.setCreatedAt(rs.getTimestamp("created_at"));
                return staff;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
