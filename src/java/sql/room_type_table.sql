/* 
 * SQL Template to create room_type table
 */
/**
 * Author:  keeth
 */
USE hotel_reservation;

CREATE TABLE IF NOT EXISTS room_type (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

INSERT IGNORE INTO room_type (room_type_id, type_name, description) VALUES
(1, 'Single', 'Cozy single room with a nice view.'),
(2, 'Double', 'Spacious double room, perfect for couples.'),
(3, 'Suite', 'Luxury suite with a living area and premium amenities.');
