CREATE DATABASE car_rental_db;
USE car_rental_db;
CREATE TABLE vehicles (
  vehicle_id INT PRIMARY KEY,
  model VARCHAR(100),
  type VARCHAR(50),
  daily_rate DECIMAL(10,2)
);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);
CREATE TABLE rentals (
  rental_id INT PRIMARY KEY,
  vehicle_id INT,
  customer_id INT,
  rental_date DATE,
  return_date DATE,
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  rental_id INT,
  amount DECIMAL(10,2),
  payment_date DATE,
  FOREIGN KEY (rental_id) REFERENCES rentals(rental_id)
);
-- Vehicles
INSERT INTO vehicles VALUES
(1, 'Swift', 'Hatchback', 1200.00),
(2, 'Innova', 'SUV', 2500.00),
(3, 'Verna', 'Sedan', 1800.00),
(4, 'Swift', 'Hatchback', 1150.00),
(5, 'Fortuner', 'SUV', 3000.00);
INSERT INTO customers VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com');
INSERT INTO rentals VALUES
(1, 1, 1, '2025-07-01', '2025-07-03'),
(2, 2, 2, '2025-07-02', '2025-07-04'),
(3, 1, 3, '2025-07-05', '2025-07-07'),
(4, 3, 1, '2025-07-08', '2025-07-09'),
(5, 1, 2, '2025-07-10', '2025-07-12'),
(6, 1, 1, '2025-07-13', '2025-07-14'),
(7, 1, 1, '2025-07-15', '2025-07-17'),
(8, 1, 1, '2025-07-18', '2025-07-20'),
(9, 1, 2, '2025-07-21', '2025-07-23'),
(10, 1, 3, '2025-07-24', '2025-07-25'),
(11, 1, 3, '2025-07-26', '2025-07-27'),
(12, 5, 2, '2025-07-27', '2025-07-28');
INSERT INTO payments VALUES
(1, 1, 2400.00, '2025-07-03'),
(2, 2, 5000.00, '2025-07-04'),
(3, 3, 2400.00, '2025-07-07'),
(4, 4, 1800.00, '2025-07-09'),
(5, 5, 3600.00, '2025-07-12'),
(6, 6, 1200.00, '2025-07-14'),
(7, 7, 2400.00, '2025-07-17'),
(8, 8, 3600.00, '2025-07-20'),
(9, 9, 3600.00, '2025-07-23'),
(10, 10, 1200.00, '2025-07-25');
SELECT 
  v.vehicle_id,
  v.model,
  v.type,
  COUNT(r.rental_id) AS total_rentals
FROM vehicles v
LEFT JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.model, v.type;
SELECT 
  v.vehicle_id,
  v.model,
  COUNT(r.rental_id) AS rentals_count
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.model
HAVING COUNT(r.rental_id) > 10;
SELECT 
  v.type,
  ROUND(AVG(p.amount), 2) AS avg_rental_cost
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
JOIN payments p ON r.rental_id = p.rental_id
GROUP BY v.type;

SELECT 
  r.rental_id,
  v.model,
  v.type,
  r.rental_date,
  r.return_date
FROM rentals r
INNER JOIN vehicles v ON r.vehicle_id = v.vehicle_id;
SELECT 
  v.vehicle_id,
  v.model,
  r.rental_id,
  p.payment_id,
  p.amount
FROM vehicles v
LEFT JOIN rentals r ON v.vehicle_id = r.vehicle_id
LEFT JOIN payments p ON r.rental_id = p.rental_id;

SELECT 
  v1.vehicle_id AS vehicle1_id,
  v2.vehicle_id AS vehicle2_id,
  v1.model,
  v1.type
FROM vehicles v1
JOIN vehicles v2 
  ON v1.model = v2.model 
  AND v1.type = v2.type 
  AND v1.vehicle_id < v2.vehicle_id;