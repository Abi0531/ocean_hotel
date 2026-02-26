/* 
 * SQL Template to create room table
 */
/**
 * Author:  keeth
 */
USE hotel_reservation;

CREATE TABLE IF NOT EXISTS room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type_id INT NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Available',
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (room_type_id) REFERENCES room_type(room_type_id)
);

INSERT IGNORE INTO room (room_number, room_type_id, price_per_night, capacity, status, description) VALUES
('101', 1, 50.00, 1, 'Available', 'Cozy single room on the first floor.'),
('102', 2, 80.00, 2, 'Available', 'Spacious double room, perfect for couples.'),
('201', 3, 150.00, 4, 'Available', 'Luxury suite with a living area and premium amenities.');
