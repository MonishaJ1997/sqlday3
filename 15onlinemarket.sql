CREATE DATABASE marketplace_db;
USE marketplace_db;

CREATE TABLE sellers (
  seller_id INT PRIMARY KEY,
  name VARCHAR(100),
  city VARCHAR(100)
);
CREATE TABLE buyers (
  buyer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  seller_id INT,
  name VARCHAR(100),
  price DECIMAL(10,2),
  FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

CREATE TABLE purchases (
  purchase_id INT PRIMARY KEY,
  product_id INT,
  buyer_id INT,
  quantity INT,
  purchase_date DATE,
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (buyer_id) REFERENCES buyers(buyer_id)
);
INSERT INTO sellers VALUES
(1, 'Seller A', 'Chennai'),
(2, 'Seller B', 'Mumbai'),
(3, 'Seller C', 'Chennai'),
(4, 'Seller D', 'Delhi');

INSERT INTO products VALUES
(1, 1, 'Rice Bag', 500.00),
(2, 1, 'Wheat Bag', 600.00),
(3, 2, 'Mobile', 15000.00),
(4, 3, 'Laptop', 45000.00),
(5, 4, 'Book', 300.00),
(6, 4, 'Pen Pack', 150.00);
INSERT INTO purchases VALUES
(1, 1, 1, 50, '2025-07-01'),
(2, 2, 2, 30, '2025-07-02'),
(3, 3, 3, 10, '2025-07-03'),
(4, 4, 1, 2, '2025-07-04'),
(5, 5, 2, 20, '2025-07-05'),
(6, 6, 1, 40, '2025-07-06'),
(7, 1, 2, 20, '2025-07-07'),
(8, 2, 3, 25, '2025-07-08'),
(9, 3, 1, 5, '2025-07-09'),
(10, 3, 2, 10, '2025-07-10');
SELECT 
  s.seller_id,
  s.name AS seller_name,
  SUM(p.quantity * pr.price) AS total_revenue
FROM sellers s
JOIN products pr ON s.seller_id = pr.seller_id
JOIN purchases p ON pr.product_id = p.product_id
GROUP BY s.seller_id, s.name;

SELECT 
  pr.name AS product_name,
  SUM(p.quantity) AS total_quantity
FROM products pr
JOIN purchases p ON pr.product_id = p.product_id
GROUP BY pr.product_id, pr.name
ORDER BY total_quantity DESC;

SELECT 
  s.name AS seller_name,
  SUM(p.quantity * pr.price) AS revenue
FROM sellers s
JOIN products pr ON s.seller_id = pr.seller_id
JOIN purchases p ON pr.product_id = p.product_id
GROUP BY s.seller_id, s.name
HAVING SUM(p.quantity * pr.price) > 100000;

SELECT 
  p.purchase_id,
  s.name AS seller_name,
  pr.name AS product_name,
  p.quantity,
  pr.price,
  (p.quantity * pr.price) AS total_price
FROM purchases p
JOIN products pr ON p.product_id = pr.product_id
JOIN sellers s ON pr.seller_id = s.seller_id;

SELECT 
  s.seller_id,
  s.name AS seller_name,
  pr.product_id,
  pr.name AS product_name
FROM sellers s
LEFT JOIN products pr ON s.seller_id = pr.seller_id;

SELECT 
  s1.name AS seller1,
  s2.name AS seller2,
  s1.city
FROM sellers s1
JOIN sellers s2 
  ON s1.city = s2.city AND s1.seller_id < s2.seller_id;

