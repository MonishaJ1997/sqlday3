DROP DATABASE IF EXISTS hotel_db;
CREATE DATABASE hotel_db;
USE hotel_db;
CREATE TABLE rooms (
  room_id INT PRIMARY KEY,
  room_type VARCHAR(50),
  price_per_night DECIMAL(10,2)
);
CREATE TABLE guests (
  guest_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);
CREATE TABLE bookings (
  booking_id INT PRIMARY KEY,
  guest_id INT,
  room_id INT,
  check_in DATE,
  check_out DATE,
  FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
  FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  booking_id INT,
  amount DECIMAL(10,2),
  payment_date DATE,
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);
-- Rooms
INSERT INTO rooms VALUES
(1, 'Deluxe', 4000.00),
(2, 'Standard', 2500.00),
(3, 'Suite', 7000.00);
INSERT INTO guests VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com');
-- Bookings
INSERT INTO bookings VALUES
(1, 1, 1, '2025-07-01', '2025-07-04'), -- 3 nights
(2, 2, 2, '2025-07-02', '2025-07-05'), -- 3 nights
(3, 1, 1, '2025-07-10', '2025-07-12'), -- 2 nights
(4, 3, 3, '2025-07-05', '2025-07-09'), -- 4 nights
(5, 1, 1, '2025-07-15', '2025-07-16'), -- 1 night
(6, 1, 1, '2025-07-20', '2025-07-21'), -- 1 night
(7, 1, 1, '2025-07-25', '2025-07-26'); -- 1 night
INSERT INTO payments VALUES
(1, 1, 12000.00, '2025-07-01'),
(2, 2, 7500.00, '2025-07-02'),
(3, 3, 8000.00, '2025-07-10'),
(4, 4, 28000.00, '2025-07-05'),
(5, 5, 4000.00, '2025-07-15'),
(6, 6, 4000.00, '2025-07-20'),
(7, 7, 4000.00, '2025-07-25');
SELECT 
  g.guest_id,
  g.name AS guest_name,
  SUM(p.amount) AS total_paid
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY g.guest_id, g.name;
-- b. Rooms booked more than 5 times
SELECT 
  r.room_id,
  r.room_type,
  COUNT(b.booking_id) AS times_booked
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_type
HAVING COUNT(b.booking_id) > 5;
SELECT 
  r.room_type,
  AVG(DATEDIFF(b.check_out, b.check_in)) AS avg_stay_duration
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
GROUP BY r.room_type;
SELECT 
  g.name AS guest_name,
  r.room_type,
  b.check_in,
  b.check_out
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN rooms r ON b.room_id = r.room_id;
SELECT 
  r.room_id,
  r.room_type,
  b.booking_id,
  b.check_in,
  b.check_out
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
UNION
SELECT 
  r.room_id,
  r.room_type,
  b.booking_id,
  b.check_in,
  b.check_out
FROM bookings b
LEFT JOIN rooms r ON r.room_id = b.room_id;
SELECT 
  g1.name AS guest_name,
  b1.room_id,
  b1.booking_id AS booking1,
  b2.booking_id AS booking2
FROM bookings b1
JOIN bookings b2 
  ON b1.guest_id = b2.guest_id AND b1.room_id = b2.room_id AND b1.booking_id < b2.booking_id
JOIN guests g1 ON b1.guest_id = g1.guest_id;