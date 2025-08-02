CREATE DATABASE bookstore_db;
DROP DATABASE IF EXISTS bookstore_db;
DROP DATABASE IF EXISTS bookstore_db;
USE bookstore_db;
CREATE DATABASE bookstore_db;
USE bookstore_db;
CREATE TABLE authors (
  author_id INT PRIMARY KEY,
  name VARCHAR(100)
);
CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(100),
  author_id INT,
  genre VARCHAR(50),
  rating DECIMAL(2,1),
  FOREIGN KEY (author_id) REFERENCES authors(author_id)
);
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);
CREATE TABLE sales (
  sale_id INT PRIMARY KEY,
  book_id INT,
  customer_id INT,
  quantity INT,
  sale_date DATE,
  FOREIGN KEY (book_id) REFERENCES books(book_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO authors VALUES
(1, 'J.K. Rowling'),
(2, 'George R.R. Martin'),
(3, 'Harper Lee'),
(4, 'Paulo Coelho');
INSERT INTO books VALUES
(1, 'Harry Potter', 1, 'Fantasy', 4.8),
(2, 'Game of Thrones', 2, 'Fantasy', 4.6),
(3, 'To Kill a Mockingbird', 3, 'Classic', 4.9),
(4, 'The Alchemist', 4, 'Philosophy', 4.4),
(5, 'The Casual Vacancy', 1, 'Drama', 3.9);
-- Customers
INSERT INTO customers VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com'),
(4, 'Diana', 'diana@example.com');
-- Customers
INSERT INTO customers VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com'),
(4, 'Diana', 'diana@example.com');
SELECT 
  a.name AS author_name,
  SUM(s.quantity) AS total_books_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN sales s ON b.book_id = s.book_id
GROUP BY a.name
ORDER BY total_books_sold DESC;SELECT 
  b.title,
  b.rating,
  SUM(s.quantity) AS total_sold
FROM books b
JOIN sales s ON b.book_id = s.book_id
GROUP BY b.book_id, b.title, b.rating
HAVING b.rating > 4.5 AND SUM(s.quantity) > 100;


CREATE TABLE sales (
  sale_id INT PRIMARY KEY,
  book_id INT,
  customer_id INT,
  quantity INT,
  sale_date DATE,
  FOREIGN KEY (book_id) REFERENCES books(book_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
SELECT 
  a.name AS author_name,
  SUM(s.quantity) AS total_books_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN sales s ON b.book_id = s.book_id
GROUP BY a.name
ORDER BY total_books_sold DESC;

SELECT 
  b.title,
  b.rating,
  SUM(s.quantity) AS total_sold
FROM books b
JOIN sales s ON b.book_id = s.book_id
GROUP BY b.book_id, b.title, b.rating
HAVING b.rating > 4.5 AND SUM(s.quantity) > 100;

SELECT 
  c.name,
  COUNT(s.sale_id) AS total_purchases
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(s.sale_id) > 5;

SELECT 
  c.name AS customer_name,
  b.title AS book_title,
  s.quantity,
  s.sale_date
FROM sales s
JOIN books b ON s.book_id = b.book_id
JOIN customers c ON s.customer_id = c.customer_id;

SELECT 
  a.author_id,
  a.name AS author_name,
  b.book_id,
  b.title
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id

UNION

SELECT 
  a.author_id,
  a.name,
  b.book_id,
  b.title
FROM books b
LEFT JOIN authors a ON b.author_id = a.author_id;

SELECT 
  b1.title AS book1,
  b2.title AS book2,
  b1.genre
FROM books b1
JOIN books b2 
  ON b1.genre = b2.genre AND b1.book_id < b2.book_id;


