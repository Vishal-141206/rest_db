-- Create Database
CREATE DATABASE restaurant_db;
USE restaurant_db;

-- Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100)
);

-- Tables
CREATE TABLE restaurant_tables (
    table_id INT AUTO_INCREMENT PRIMARY KEY,
    capacity INT NOT NULL,
    location VARCHAR(50)
);

-- Reservations
CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    table_id INT,
    reservation_date DATE,
    time_slot TIME,
    status VARCHAR(20) DEFAULT 'Booked',

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (table_id) REFERENCES restaurant_tables(table_id)
);

-- Constraint
ALTER TABLE reservations
ADD CONSTRAINT unique_booking 
UNIQUE (table_id, reservation_date, time_slot);

-- Sample Data
INSERT INTO restaurant_tables (capacity, location) VALUES
(2, 'Window'),
(4, 'Center'),
(6, 'Outdoor');

INSERT INTO customers (name, phone, email) VALUES
('Rahul', '9876543210', 'rahul@mail.com'),
('Anita', '9123456780', 'anita@mail.com');

-- Stored Procedure
DELIMITER //

CREATE PROCEDURE add_reservation(
    IN cust_id INT,
    IN tbl_id INT,
    IN res_date DATE,
    IN res_time TIME
)
BEGIN
    INSERT INTO reservations (customer_id, table_id, reservation_date, time_slot)
    VALUES (cust_id, tbl_id, res_date, res_time);
END //

DELIMITER ;

-- View
CREATE VIEW reservation_view AS
SELECT c.name, r.table_id, r.reservation_date, r.time_slot
FROM reservations r
JOIN customers c ON r.customer_id = c.customer_id;

-- Index
CREATE INDEX idx_date_time 
ON reservations(reservation_date, time_slot);