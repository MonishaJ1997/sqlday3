DROP DATABASE IF EXISTS flight_db;
CREATE DATABASE flight_db;CREATE DATABASE flight_db;
USE flight_db;

CREATE TABLE airlines (
  airline_id INT PRIMARY KEY,
  name VARCHAR(100)
);

CREATE TABLE flights (
  flight_id INT PRIMARY KEY,
  airline_id INT,
  route VARCHAR(100),
  capacity INT,
  FOREIGN KEY (airline_id) REFERENCES airlines(airline_id)
);

CREATE TABLE passengers (
  passenger_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);

CREATE TABLE bookings (
  booking_id INT PRIMARY KEY,
  flight_id INT,
  passenger_id INT,
  booking_date DATE,
  FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
  FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id)
);
-- Airlines
INSERT INTO airlines VALUES
(1, 'Air India'),
(2, 'IndiGo'),
(3, 'SpiceJet');

INSERT INTO flights VALUES
(1, 1, 'Chennai-Delhi', 180),
(2, 2, 'Mumbai-Bangalore', 160),
(3, 2, 'Delhi-Kolkata', 150),
(4, 3, 'Mumbai-Chennai', 170),
(5, 3, 'Kolkata-Goa', 140);
INSERT INTO passengers VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com'),
(4, 'Diana', 'diana@example.com');

INSERT INTO bookings VALUES
(1, 1, 1, '2025-07-01'),
(2, 1, 2, '2025-07-01'),
(3, 1, 3, '2025-07-02'),
(4, 2, 1, '2025-07-02'),
(5, 2, 2, '2025-07-03'),
(6, 2, 3, '2025-07-04'),
(7, 2, 4, '2025-07-04'),
(8, 3, 1, '2025-07-05'),
(9, 3, 1, '2025-07-06'),
(10, 4, 2, '2025-07-06'),
(11, 4, 2, '2025-07-07'),
(12, 4, 2, '2025-07-08'),
(13, 4, 2, '2025-07-09'),
(14, 4, 2, '2025-07-10'),
(15, 4, 2, '2025-07-11'),
(16, 4, 2, '2025-07-12'),
(17, 5, 3, '2025-07-12');

SELECT 
  a.airline_id,
  a.name AS airline_name,
  COUNT(b.booking_id) AS total_bookings
FROM airlines a
JOIN flights f ON a.airline_id = f.airline_id
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY a.airline_id, a.name;

SELECT 
  p.name AS passenger_name,
  COUNT(b.booking_id) AS total_flights
FROM passengers p
JOIN bookings b ON p.passenger_id = b.passenger_id
GROUP BY p.passenger_id, p.name
ORDER BY total_flights DESC;

SELECT 
  f.flight_id,
  f.route,
  f.capacity,
  COUNT(b.booking_id) AS total_booked,
  ROUND((COUNT(b.booking_id) / f.capacity) * 100, 2) AS occupancy_percent
FROM flights f
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY f.flight_id, f.route, f.capacity
HAVING occupancy_percent > 80;

SELECT 
  b.booking_id,
  p.name AS passenger_name,
  f.route,
  b.booking_date
FROM bookings b
JOIN flights f ON b.flight_id = f.flight_id
JOIN passengers p ON b.passenger_id = p.passenger_id;

SELECT 
  a.airline_id,
  a.name AS airline_name,
  f.flight_id,
  f.route
FROM flights f
RIGHT JOIN airlines a ON f.airline_id = a.airline_id

UNION

SELECT 
  a.airline_id,
  a.name,
  NULL AS flight_id,
  NULL AS route
FROM airlines a
WHERE a.airline_id NOT IN (SELECT DISTINCT airline_id FROM flights);

SELECT 
  a.airline_id,
  a.name AS airline_name,
  f.flight_id,
  f.route
FROM flights f
RIGHT JOIN airlines a ON f.airline_id = a.airline_id

UNION

SELECT 
  a.airline_id,
  a.name,
  NULL AS flight_id,
  NULL AS route
FROM airlines a
WHERE a.airline_id NOT IN (SELECT DISTINCT airline_id FROM flights);

SELECT 
  p1.name AS passenger1,
  p2.name AS passenger2,
  f.route
FROM bookings b1
JOIN bookings b2 ON b1.flight_id = b2.flight_id AND b1.passenger_id < b2.passenger_id
JOIN passengers p1 ON b1.passenger_id = p1.passenger_id
JOIN passengers p2 ON b2.passenger_id = p2.passenger_id
JOIN flights f ON b1.flight_id = f.flight_id;


