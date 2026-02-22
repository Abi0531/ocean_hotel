/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  keeth
 * Created: 20 Feb 2026
 */

USE hotel_reservation;

CREATE TABLE IF NOT EXISTS role (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT IGNORE INTO role (role_id, role_name) VALUES (1,'ADMIN');
INSERT IGNORE INTO role (role_id, role_name) VALUES (2,'STAFF');
