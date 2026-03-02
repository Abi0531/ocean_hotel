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
                                                        "role_name VARCHAR(50) NOT NULL UNIQUE)");

                        // Insert Roles
                        stmt.executeUpdate(
                                        "INSERT IGNORE INTO role (role_id, role_name) VALUES (1,'ADMIN')");
                        stmt.executeUpdate(
                                        "INSERT IGNORE INTO role (role_id, role_name) VALUES (2,'STAFF')");

                        // Create Staff Table
                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS staff (" +
                                                        "staff_id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "name VARCHAR(100) NOT NULL," +
                                                        "email VARCHAR(150) UNIQUE," +
                                                        "email_verified_at TIMESTAMP NULL," +
                                                        "password VARCHAR(255) NOT NULL," +
                                                        "image TEXT," +
                                                        "role_id INT NOT NULL," +
                                                        "two_factor_secret TEXT," +
                                                        "two_factor_recovery_codes TEXT," +
                                                        "photo VARCHAR(255)," +
                                                        "profile_photo_path VARCHAR(255)," +
                                                        "status VARCHAR(50) DEFAULT 'ACTIVE'," +
                                                        "remember_token VARCHAR(100)," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,"
                                                        +
                                                        "FOREIGN KEY (role_id) REFERENCES role(role_id))");

                        // Insert Default Admin (Passwords are hashed 'admin123' and 'staff123')
                        stmt.executeUpdate(
                                        "INSERT IGNORE INTO staff (staff_id, name, email, password, role_id) VALUES " +
                                                        "(1,'System Administrator','admin@ocean.com','admin123',1), "
                                                        +
                                                        "(2,'System Staff','staff@ocean.com','staff123',2)");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS customer (" +
                                                        "customer_id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "first_name VARCHAR(100) NOT NULL," +
                                                        "last_name VARCHAR(100) NOT NULL," +
                                                        "email VARCHAR(150) NOT NULL UNIQUE," +
                                                        "password VARCHAR(255) NOT NULL," +
                                                        "phone VARCHAR(20) NOT NULL," +
                                                        "address VARCHAR(255)," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS room_type (" +
                                                        "room_type_id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "type_name VARCHAR(100) NOT NULL," +
                                                        "description TEXT)");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS room (" +
                                                        "room_id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "room_number VARCHAR(50) NOT NULL UNIQUE," +
                                                        "room_type_id INT," +
                                                        "price_per_night DECIMAL(10, 2) NOT NULL," +
                                                        "capacity INT NOT NULL," +
                                                        "status VARCHAR(50) DEFAULT 'AVAILABLE'," +
                                                        "description TEXT," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "FOREIGN KEY (room_type_id) REFERENCES room_type(room_type_id))");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS contact_message (" +
                                                        "id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "first_name VARCHAR(100) NOT NULL," +
                                                        "last_name VARCHAR(100) NOT NULL," +
                                                        "email VARCHAR(150) NOT NULL," +
                                                        "phone VARCHAR(50)," +
                                                        "subject VARCHAR(100) NOT NULL," +
                                                        "check_in_date DATE," +
                                                        "message_body TEXT NOT NULL," +
                                                        "customer_id INT NULL," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE SET NULL)");

                        System.out.println("Tables created successfully.");

                } catch (Exception e) {
                        e.printStackTrace();
                }
        }
}