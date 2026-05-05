CREATE DATABASE dead_inventory;
USE dead_inventory;

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(255) NOT NULL
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    status VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO rooms (room_name) VALUES
('Deluxe A'),('Deluxe B'),('Suite A'),('Suite B'),('Standard A');

INSERT INTO bookings (room_id, status) VALUES
(1,'COMPLETED'),
(1,'CANCELLED'),
(2,'COMPLETED'),
(NULL,'FAILED');

SELECT 
    r.room_id,
    r.room_name
FROM rooms r
LEFT JOIN bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;