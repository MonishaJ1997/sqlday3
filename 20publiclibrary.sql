DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;
CREATE TABLE members (
  member_id INT PRIMARY KEY,
  name VARCHAR(100),
  city VARCHAR(100)
);

CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(200),
  author VARCHAR(100)
);
CREATE TABLE checkouts (
  checkout_id INT PRIMARY KEY,
  member_id INT,
  book_id INT,
  checkout_date DATE,
  return_date DATE,
  FOREIGN KEY (member_id) REFERENCES members(member_id),
  FOREIGN KEY (book_id) REFERENCES books(book_id)
);
CREATE TABLE fines (
  fine_id INT PRIMARY KEY,
  member_id INT,
  amount DECIMAL(10,2),
  reason VARCHAR(255),
  FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO members VALUES
(1, 'Alice', 'Chennai'),
(2, 'Bob', 'Mumbai'),
(3, 'Charlie', 'Chennai'),
(4, 'Diana', 'Delhi');

INSERT INTO books VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald'),
(2, '1984', 'George Orwell'),
(3, 'To Kill a Mockingbird', 'Harper Lee'),
(4, 'Pride and Prejudice', 'Jane Austen'),
(5, 'The Hobbit', 'J.R.R. Tolkien');
-- Checkouts
INSERT INTO checkouts VALUES
(1, 1, 1, '2025-07-01', '2025-07-10'),
(2, 2, 2, '2025-07-02', '2025-07-12'),
(3, 1, 3, '2025-07-03', '2025-07-11'),
(4, 3, 1, '2025-07-04', '2025-07-13'),
(5, 3, 2, '2025-07-05', '2025-07-15'),
(6, 3, 3, '2025-07-06', '2025-07-16'),
(7, 4, 1, '2025-07-07', '2025-07-17'),
(8, 2, 3, '2025-07-08', '2025-07-18'),
(9, 1, 1, '2025-07-09', '2025-07-19'),
(10, 1, 1, '2025-07-20', '2025-07-30');
INSERT INTO fines VALUES
(1, 1, 200.00, 'Late return'),
(2, 2, 700.00, 'Lost book'),
(3, 3, 300.00, 'Damaged'),
(4, 2, 200.00, 'Late return');
SELECT 
  m.name AS member_name,
  COUNT(c.checkout_id) AS books_issued
FROM members m
JOIN checkouts c ON m.member_id = c.member_id
GROUP BY m.member_id, m.name;
SELECT 
  b.title,
  COUNT(c.checkout_id) AS total_checkouts
FROM books b
JOIN checkouts c ON b.book_id = c.book_id
GROUP BY b.book_id, b.title
HAVING total_checkouts > 5;

SELECT 
  b.title,
  COUNT(c.checkout_id) AS total_checkouts
FROM books b
JOIN checkouts c ON b.book_id = c.book_id
GROUP BY b.book_id, b.title
HAVING total_checkouts > 5;

SELECT 
  c.checkout_id,
  m.name AS member_name,
  b.title AS book_title,
  c.checkout_date,
  c.return_date
FROM checkouts c
JOIN members m ON c.member_id = m.member_id
JOIN books b ON c.book_id = b.book_id;

SELECT 
  b.book_id,
  b.title,
  c.checkout_id,
  c.checkout_date
FROM books b
LEFT JOIN checkouts c ON b.book_id = c.book_id;

SELECT 
  m1.name AS member1,
  m2.name AS member2,
  b.title AS common_book
FROM checkouts c1
JOIN checkouts c2 
  ON c1.book_id = c2.book_id AND c1.member_id < c2.member_id
JOIN members m1 ON c1.member_id = m1.member_id
JOIN members m2 ON c2.member_id = m2.member_id
JOIN books b ON c1.book_id = b.book_id;
