CREATE DATABASE loan_db;
USE loan_db;

CREATE TABLE officers (
  officer_id INT PRIMARY KEY,
  name VARCHAR(100),
  branch VARCHAR(100)
);
CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  name VARCHAR(100),
  city VARCHAR(100)
);



DROP TABLE IF EXISTS repayments;
CREATE TABLE repayments (
  repayment_id INT PRIMARY KEY,
  loan_id INT,
  amount_paid DECIMAL(12,2),
  payment_date DATE,
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
DROP TABLE IF EXISTS loans;
CREATE TABLE loans (
  loan_id INT PRIMARY KEY,
  client_id INT,
  officer_id INT,
  amount DECIMAL(12,2),
  loan_date DATE,
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (officer_id) REFERENCES officers(officer_id)
);
INSERT INTO officers VALUES
(1, 'Officer A', 'Chennai'),
(2, 'Officer B', 'Mumbai'),
(3, 'Officer C', 'Delhi');

INSERT INTO clients VALUES
(1, 'Client X', 'Chennai'),
(2, 'Client Y', 'Mumbai'),
(3, 'Client Z', 'Chennai'),
(4, 'Client W', 'Delhi');

INSERT INTO loans VALUES
(1, 1, 1, 500000, '2025-07-01'),
(2, 2, 2, 300000, '2025-07-02'),
(3, 3, 1, 200000, '2025-07-03'),
(4, 4, 3, 700000, '2025-07-04'),
(5, 1, 1, 250000, '2025-07-05'),
(6, 1, 1, 100000, '2025-07-06'),
(7, 2, 2, 450000, '2025-07-07'),
(8, 3, 1, 300000, '2025-07-08'),
(9, 3, 1, 150000, '2025-07-09'),
(10, 3, 1, 100000, '2025-07-10'),
(11, 3, 1, 120000, '2025-07-11');

INSERT INTO repayments VALUES
(1, 1, 100000, '2025-07-10'),
(2, 1, 200000, '2025-07-20'),
(3, 2, 150000, '2025-07-11'),
(4, 3, 100000, '2025-07-12'),
(5, 4, 250000, '2025-07-12'),
(6, 4, 300000, '2025-07-15'),
(7, 5, 80000, '2025-07-16'),
(8, 6, 100000, '2025-07-17'),
(9, 8, 300000, '2025-07-18');
SELECT 
  o.name AS officer_name,
  COUNT(l.loan_id) AS total_loans
FROM officers o
JOIN loans l ON o.officer_id = l.officer_id
GROUP BY o.officer_id, o.name;
SELECT 
  o.name AS officer_name,
  COUNT(l.loan_id) AS approved_loans
FROM officers o
JOIN loans l ON o.officer_id = l.officer_id
GROUP BY o.officer_id, o.name
HAVING COUNT(l.loan_id) > 10;
SELECT 
  c.name AS client_name,
  o.name AS officer_name,
  l.amount,
  l.loan_date
FROM loans l
JOIN clients c ON l.client_id = c.client_id
JOIN officers o ON l.officer_id = o.officer_id;
-- Repayments matched with loans
SELECT 
  l.loan_id,
  r.repayment_id,
  l.amount AS loan_amount,
  r.amount_paid,
  r.payment_date
FROM loans l
LEFT JOIN repayments r ON l.loan_id = r.loan_id

UNION

-- Loans missing (repayments without matching loans)
SELECT 
  l.loan_id,
  r.repayment_id,
  l.amount,
  r.amount_paid,
  r.payment_date
FROM repayments r
LEFT JOIN loans l ON r.loan_id = l.loan_id
WHERE l.loan_id IS NULL;
SELECT 
  c1.name AS client1,
  c2.name AS client2,
  c1.city
FROM clients c1
JOIN clients c2 
  ON c1.city = c2.city AND c1.client_id < c2.client_id;
