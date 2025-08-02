USE bank_db;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  city VARCHAR(100)
);
CREATE TABLE accounts (
  account_id INT PRIMARY KEY,
  customer_id INT,
  account_type VARCHAR(50),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE transactions (
  transaction_id INT PRIMARY KEY,
  account_id INT,
  transaction_type VARCHAR(20), -- 'deposit' or 'withdrawal'
  amount DECIMAL(10,2),
  transaction_date DATE,
  FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
INSERT INTO customers VALUES
(1, 'Alice', 'Chennai'),
(2, 'Bob', 'Mumbai'),
(3, 'Charlie', 'Chennai'),
(4, 'David', 'Delhi');
INSERT INTO accounts VALUES
(101, 1, 'Savings'),
(102, 2, 'Current'),
(103, 3, 'Savings'),
(104, 4, 'Savings'),

(105, 1, 'Current');
INSERT INTO transactions VALUES
(1, 101, 'deposit', 5000.00, '2025-07-01'),
(2, 101, 'withdrawal', 2000.00, '2025-07-03'),
(3, 102, 'deposit', 8000.00, '2025-07-02'),
(4, 102, 'withdrawal', 12000.00, '2025-07-04'),
(5, 103, 'deposit', 3000.00, '2025-07-05'),
(6, 103, 'withdrawal', 500.00, '2025-07-06'),
(7, 101, 'withdrawal', 4000.00, '2025-07-10'),
(8, 105, 'deposit', 7000.00, '2025-07-11');
SELECT 
  account_id,
  SUM(CASE WHEN transaction_type = 'deposit' THEN amount ELSE 0 END) AS total_deposits,
  SUM(CASE WHEN transaction_type = 'withdrawal' THEN amount ELSE 0 END) AS total_withdrawals
FROM transactions
GROUP BY account_id;
-- b. Highest and lowest transaction amounts
SELECT 
  MAX(amount) AS highest_transaction,
  MIN(amount) AS lowest_transaction
FROM transactions;
SELECT 
  account_id,
  SUM(CASE WHEN transaction_type = 'withdrawal' THEN amount ELSE 0 END) AS total_withdrawals
FROM transactions
GROUP BY account_id
HAVING total_withdrawals > 10000;
SELECT 
  c.customer_id,
  c.name AS customer_name,
  c.city,
  a.account_id,
  a.account_type
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id;
-- e. LEFT JOIN to show accounts with no transactions
SELECT 
  a.account_id,
  a.account_type,
  c.name AS customer_name,
  t.transaction_id
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE t.transaction_id IS NULL;
-- f. SELF JOIN to find customers from the same city
SELECT 
  c1.name AS customer1,
  c2.name AS customer2,
  c1.city
FROM customers c1
JOIN customers c2 ON 
  c1.city = c2.city AND 
  c1.customer_id < c2.customer_id;
