CREATE DATABASE IF NOT EXISTS online_retail;
USE online_retail;
-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10, 2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
-- Customers
INSERT INTO customers (customer_id, customer_name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Diana'); --
INSERT INTO products (product_id, product_name, price) VALUES
(101, 'Laptop', 50000),
(102, 'Mouse', 500),
(103, 'Keyboard', 1000),
(104, 'Monitor', 7000),
(105, 'USB Cable', 200); 
-- Orders
INSERT INTO orders (order_id, customer_id, order_date) VALUES
(201, 1, '2024-01-10'),
(202, 1, '2024-02-05'),
(203, 2, '2024-03-15'),
(204, 3, '2024-04-20');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity) VALUES
(1, 201, 101, 1),  -- Alice buys Laptop
(2, 201, 102, 2),  -- + 2 Mice
(3, 202, 104, 1),  -- Alice buys Monitor
(4, 203, 102, 3),  -- Bob buys 3 Mice
(5, 203, 103, 2),  -- + 2 Keyboards
(6, 204, 104, 2),  -- Charlie buys 2 Monitors
(7, 204, 103, 1);  -- + 1 Keyboard
SELECT 
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name;
SELECT 
    p.product_name,
    COUNT(oi.order_item_id) AS times_sold,
    SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

SELECT 
    p.product_name,
    SUM(oi.quantity * p.price) AS total_sales
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
HAVING SUM(oi.quantity * p.price) > 10000;

SELECT 
    o.order_id,
    c.customer_name,
    p.product_name,
    oi.quantity,
    (oi.quantity * p.price) AS total_price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;
SELECT 
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT 
    p.product_name,
    oi.order_item_id
FROM products p
RIGHT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;