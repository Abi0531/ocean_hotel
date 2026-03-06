package util;

import java.sql.Connection;
import java.sql.Statement;

public class DatabaseInitializer {

        public static void initialize() {

                try (Connection con = DBConnection.getConnection();
                                Statement stmt = con.createStatement()) {

                        // 1. Create Database
                        stmt.executeUpdate("CREATE DATABASE IF NOT EXISTS hotel_reservation");

                        System.out.println("Database created or already exists.");

                } catch (Exception e) {
                        e.printStackTrace();
                }

                // 2. Create Tables inside database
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

                        // Create Room Type Table
                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS room_type (" +
                                                        "type_id INT PRIMARY KEY AUTO_INCREMENT," +
                                                        "type_name VARCHAR(100) NOT NULL UNIQUE," +
                                                        "description TEXT," +
                                                        "base_price DECIMAL(10,2) NOT NULL," +
                                                        "max_adults INT NOT NULL," +
                                                        "max_children INT DEFAULT 0," +
                                                        "bed_type VARCHAR(100)," +
                                                        "image_url VARCHAR(255) NOT NULL," +
                                                        "total_rooms INT DEFAULT 0," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP)");

                        // Create Room Table
                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS room (" +
                                                        "room_id INT PRIMARY KEY AUTO_INCREMENT," +
                                                        "room_number VARCHAR(20) NOT NULL UNIQUE," +
                                                        "type_id INT NOT NULL," +
                                                        "floor_number INT," +
                                                        "status ENUM('Available', 'Occupied', 'Maintenance', 'Reserved') DEFAULT 'Available',"
                                                        +
                                                        "is_active BOOLEAN DEFAULT TRUE," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,"
                                                        +
                                                        "CONSTRAINT fk_room_type " +
                                                        "FOREIGN KEY (type_id) " +
                                                        "REFERENCES room_type(type_id) " +
                                                        "ON DELETE CASCADE)");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS reservation (" +
                                                        "reservation_id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "booking_ref VARCHAR(20) NOT NULL UNIQUE," +
                                                        "customer_id INT NULL," +
                                                        "guest_first_name VARCHAR(100) NOT NULL," +
                                                        "guest_last_name VARCHAR(100) NOT NULL," +
                                                        "guest_email VARCHAR(150) NOT NULL," +
                                                        "guest_phone VARCHAR(50) NOT NULL," +
                                                        "guest_country VARCHAR(100)," +
                                                        "check_in_date DATE NOT NULL," +
                                                        "check_out_date DATE NOT NULL," +
                                                        "num_guests INT NOT NULL," +
                                                        "num_nights INT NOT NULL," +
                                                        "room_type_id INT NOT NULL," +
                                                        "total_room_rate DECIMAL(10, 2) NOT NULL," +
                                                        "add_ons VARCHAR(255)," +
                                                        "add_ons_cost DECIMAL(10, 2) DEFAULT 0.00," +
                                                        "total_amount DECIMAL(10, 2) NOT NULL," +
                                                        "special_requests TEXT," +
                                                        "status ENUM('Pending', 'Confirmed', 'Cancelled', 'Checked-in', 'Checked-out') DEFAULT 'Pending',"
                                                        +
                                                        "email_token VARCHAR(100)," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,"
                                                        +
                                                        "FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE SET NULL,"
                                                        +
                                                        "FOREIGN KEY (room_type_id) REFERENCES room_type(type_id))");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS reservation_room (" +
                                                        "reservation_id INT NOT NULL," +
                                                        "room_id INT NOT NULL," +
                                                        "PRIMARY KEY (reservation_id, room_id)," +
                                                        "FOREIGN KEY (reservation_id) REFERENCES reservation(reservation_id) ON DELETE CASCADE,"
                                                        +
                                                        "FOREIGN KEY (room_id) REFERENCES room(room_id))");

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

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS booking (" +
                                                        "booking_id INT AUTO_INCREMENT PRIMARY KEY," +
                                                        "booking_ref VARCHAR(20) NOT NULL UNIQUE," +
                                                        "customer_id INT NULL," +
                                                        "guest_first_name VARCHAR(100) NOT NULL," +
                                                        "guest_last_name VARCHAR(100) NOT NULL," +
                                                        "guest_email VARCHAR(150) NOT NULL," +
                                                        "guest_phone VARCHAR(50) NOT NULL," +
                                                        "check_in_date DATE NOT NULL," +
                                                        "check_out_date DATE NOT NULL," +
                                                        "num_guests INT NOT NULL," +
                                                        "num_nights INT NOT NULL," +
                                                        "total_amount DECIMAL(10, 2) NOT NULL," +
                                                        "status ENUM('pending', 'confirm', 'cancel', 'checked_in', 'complete') DEFAULT 'pending',"
                                                        +
                                                        "reservation_id INT NOT NULL," +
                                                        "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                                                        "FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE SET NULL,"
                                                        +
                                                        "FOREIGN KEY (reservation_id) REFERENCES reservation(reservation_id))");

                        stmt.executeUpdate(
                                        "CREATE TABLE IF NOT EXISTS booking_room (" +
                                                        "booking_id INT NOT NULL," +
                                                        "room_id INT NOT NULL," +
                                                        "PRIMARY KEY (booking_id, room_id)," +
                                                        "FOREIGN KEY (booking_id) REFERENCES booking(booking_id) ON DELETE CASCADE,"
                                                        +
                                                        "FOREIGN KEY (room_id) REFERENCES room(room_id))");

                        System.out.println("Tables created successfully.");

                } catch (Exception e) {
                        e.printStackTrace();
                }
        }
}