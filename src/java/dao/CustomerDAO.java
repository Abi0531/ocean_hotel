/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import model.Customer;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {
    private Connection conn;

    public CustomerDAO(Connection conn) {
        this.conn = conn;
    }

    // Add Customer
    public boolean addCustomer(Customer customer) throws SQLException {
        String sql = "INSERT INTO customer (first_name, last_name, email, password, phone, address) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, customer.getFirstName());
            stmt.setString(2, customer.getLastName());
            stmt.setString(3, customer.getEmail());
            stmt.setString(4, customer.getPassword());
            stmt.setString(5, customer.getPhone());
            stmt.setString(6, customer.getAddress());

            return stmt.executeUpdate() > 0;
        }
    }

    // Get Customer by ID
    public Customer getCustomerById(int id) throws SQLException {
        String sql = "SELECT * FROM customer WHERE customer_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new Customer(
                        rs.getInt("customer_id"),
                        rs.getString("first_name"),
                        rs.getString("last_name"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("phone"),
                        rs.getString("address"),
                        rs.getTimestamp("created_at")
                );
            }
        }
        return null;
    }

    // Get All Customers
    public List<Customer> getAllCustomers() throws SQLException {
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM customer";

        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Customer customer = new Customer(
                        rs.getInt("customer_id"),
                        rs.getString("first_name"),
                        rs.getString("last_name"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("phone"),
                        rs.getString("address"),
                        rs.getTimestamp("created_at")
                );
                list.add(customer);
            }
        }
        return list;
    }

    // Update Customer
    public boolean updateCustomer(Customer customer) throws SQLException {
        if (customer.getPassword() != null && !customer.getPassword().trim().isEmpty()) {
            String sql = "UPDATE customer SET first_name=?, last_name=?, email=?, password=?, phone=?, address=? WHERE customer_id=?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, customer.getFirstName());
                stmt.setString(2, customer.getLastName());
                stmt.setString(3, customer.getEmail());
                stmt.setString(4, customer.getPassword());
                stmt.setString(5, customer.getPhone());
                stmt.setString(6, customer.getAddress());
                stmt.setInt(7, customer.getCustomerId());
                return stmt.executeUpdate() > 0;
            }
        } else {
            String sql = "UPDATE customer SET first_name=?, last_name=?, email=?, phone=?, address=? WHERE customer_id=?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, customer.getFirstName());
                stmt.setString(2, customer.getLastName());
                stmt.setString(3, customer.getEmail());
                stmt.setString(4, customer.getPhone());
                stmt.setString(5, customer.getAddress());
                stmt.setInt(6, customer.getCustomerId());
                return stmt.executeUpdate() > 0;
            }
        }
    }

    // Delete Customer
    public boolean deleteCustomer(int id) throws SQLException {
        String sql = "DELETE FROM customer WHERE customer_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        }
    }

    // Get Customer by Email
    public Customer getCustomerByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM customer WHERE email=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new Customer(
                        rs.getInt("customer_id"),
                        rs.getString("first_name"),
                        rs.getString("last_name"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("phone"),
                        rs.getString("address"),
                        rs.getTimestamp("created_at")
                );
            }
        }
        return null;
    }

    // Change Password
    public boolean changePassword(int customerId, String newPassword) throws SQLException {
        String sql = "UPDATE customer SET password=? WHERE customer_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, newPassword);
            stmt.setInt(2, customerId);
            return stmt.executeUpdate() > 0;
        }
    }
    
}
