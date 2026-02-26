package util;

import java.sql.Connection;
import java.sql.Statement;

public class DatabaseInitializer {

    public static void initialize() {

        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement()) {

            // 1️⃣ Create Database
            stmt.executeUpdate("CREATE DATABASE IF NOT EXISTS hotel_reservation");

            System.out.println("Database created or already exists.");

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 2️⃣ Create Tables inside database
        try (Connection con = DBConnection.getDatabaseConnection();
             Statement stmt = con.createStatement()) {

            // Create Role Table
            stmt.executeUpdate(
                    "CREATE TABLE IF NOT EXISTS role (" +
                    "role_id INT AUTO_INCREMENT PRIMARY KEY," +
                    "role_name VARCHAR(50) NOT NULL UNIQUE)"
            );

            // Insert Roles
            stmt.executeUpdate(
                    "INSERT IGNORE INTO role (role_id, role_name) VALUES (1,'ADMIN')"
            );
            stmt.executeUpdate(
                    "INSERT IGNORE INTO role (role_id, role_name) VALUES (2,'STAFF')"
            );

            // Create Staff Table
            stmt.executeUpdate(
                    "CREATE TABLE IF NOT EXISTS staff (" +
                    "staff_id INT AUTO_INCREMENT PRIMARY KEY," +
                    "username VARCHAR(50) NOT NULL UNIQUE," +
                    "password VARCHAR(255) NOT NULL," +
                    "full_name VARCHAR(100) NOT NULL," +
                    "role_id INT NOT NULL," +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                    "FOREIGN KEY (role_id) REFERENCES role(role_id))"
            );

            // Insert Default Admin
            stmt.executeUpdate(
                "INSERT IGNORE INTO staff (staff_id, username, password, full_name, role_id) VALUES " +
                "(1,'admin','admin123','System Administrator',1), " +
                "(2,'staff','staff123','System Staff',2)"
            );
            
             stmt.executeUpdate(
                    "CREATE TABLE IF NOT EXISTS customer (" +
                    "customer_id INT AUTO_INCREMENT PRIMARY KEY," +
                    "first_name VARCHAR(100) NOT NULL," +
                    "last_name VARCHAR(100) NOT NULL," +
                    "email VARCHAR(150) NOT NULL UNIQUE," +
                    "password VARCHAR(255) NOT NULL," + 
                    "phone VARCHAR(20) NOT NULL," +
                    "address VARCHAR(255)," +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)"
            );

            System.out.println("Tables created successfully.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}