CREATE DATABASE food_delivery_db;
USE food_delivery_db;

CREATE TABLE restaurants (
  restaurant_id INT PRIMARY KEY,
  name VARCHAR(100),
  location VARCHAR(100)
);

CREATE TABLE delivery_agents (
  agent_id INT PRIMARY KEY,
  name VARCHAR(100)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  restaurant_id INT,
  agent_id INT,
  order_date DATE,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
  FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);

CREATE TABLE order_items (
  item_id INT PRIMARY KEY,
  order_id INT,
  item_name VARCHAR(100),
  price DECIMAL(10,2),
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO restaurants VALUES
(1, 'Tasty Bites', 'Chennai'),
(2, 'Pizza Palace', 'Mumbai'),
(3, 'Burger Hub', 'Chennai'),
(4, 'Curry Corner', 'Delhi');
INSERT INTO delivery_agents VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Deepa');
INSERT INTO orders VALUES
(101, 1, 1, '2025-07-01'),
(102, 2, 2, '2025-07-02'),
(103, 1, 1, '2025-07-03'),
(104, 3, 3, '2025-07-04'),
(105, 1, 1, '2025-07-05'),
(106, 2, 2, '2025-07-06'),
(107, 1, 1, '2025-07-07');
INSERT INTO order_items VALUES
(1, 101, 'Burger', 200.00, 2),
(2, 101, 'Fries', 100.00, 1),
(3, 102, 'Pizza', 500.00, 1),
(4, 103, 'Wrap', 150.00, 2),
(5, 104, 'Chicken Burger', 250.00, 2),
(6, 105, 'Veg Rice', 120.00, 3),
(7, 106, 'Pasta', 300.00, 1),
(8, 107, 'Sandwich', 180.00, 2);
-- a. Total orders per restaurant
SELECT 
  r.restaurant_id,
  r.name AS restaurant_name,
  COUNT(o.order_id) AS total_orders
FROM restaurants r
LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.name;
-- b. Sum of order values per delivery agent
SELECT 
  da.agent_id,
  da.name AS agent_name,
  SUM(oi.price * oi.quantity) AS total_order_value
FROM delivery_agents da
JOIN orders o ON da.agent_id = o.agent_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY da.agent_id, da.name;
SELECT 
  r.restaurant_id,
  r.name AS restaurant_name,
  SUM(oi.price * oi.quantity) AS total_revenue
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY r.restaurant_id, r.name
HAVING total_revenue > 50000;
SELECT 
  o.order_id,
  r.name AS restaurant_name,
  o.order_date
FROM orders o
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id;
SELECT 
  da.agent_id,
  da.name AS agent_name,
  o.order_id,
  o.order_date
FROM delivery_agents da
LEFT JOIN orders o ON da.agent_id = o.agent_id;

SELECT 
  r1.name AS restaurant1,
  r2.name AS restaurant2,
  r1.location
FROM restaurants r1
JOIN restaurants r2 
  ON r1.location = r2.location AND r1.restaurant_id < r2.restaurant_id;
  
