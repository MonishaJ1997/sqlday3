CREATE DATABASE crm_db;
USE crm_db;

CREATE TABLE sales_reps (
  rep_id INT PRIMARY KEY,
  name VARCHAR(100),
  region VARCHAR(50)
);
CREATE TABLE leads (
  lead_id INT PRIMARY KEY,
  rep_id INT,
  lead_date DATE,
  converted_date DATE,
  converted BOOLEAN,
  FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  rep_id INT,
  name VARCHAR(100),
  FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

CREATE TABLE meetings (
  meeting_id INT PRIMARY KEY,
  rep_id INT,
  client_id INT,
  meeting_date DATE,
  FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id),
  FOREIGN KEY (client_id) REFERENCES clients(client_id)
);
INSERT INTO sales_reps VALUES
(1, 'Alice', 'South'),
(2, 'Bob', 'North'),
(3, 'Charlie', 'South'),
(4, 'David', 'West');
INSERT INTO leads VALUES
(1, 1, '2025-06-01', '2025-06-05', TRUE),
(2, 1, '2025-06-03', NULL, FALSE),
(3, 2, '2025-06-04', '2025-06-10', TRUE),
(4, 2, '2025-06-06', '2025-06-08', TRUE),
(5, 2, '2025-06-07', NULL, FALSE),
(6, 3, '2025-06-05', '2025-06-09', TRUE),
(7, 1, '2025-06-10', '2025-06-11', TRUE),
(8, 1, '2025-06-12', '2025-06-14', TRUE),
(9, 1, '2025-06-15', '2025-06-20', TRUE),
(10, 1, '2025-06-18', '2025-06-19', TRUE),
(11, 1, '2025-06-21', '2025-06-23', TRUE);
INSERT INTO clients VALUES
(1, 1, 'Client A'),
(2, 2, 'Client B'),
(3, 3, 'Client C'),
(4, 1, 'Client D');

INSERT INTO meetings VALUES
(1, 1, 1, '2025-07-01'),
(2, 1, 4, '2025-07-03'),
(3, 2, 2, '2025-07-04'),
(4, 3, 3, '2025-07-05');
-- a. Count leads per sales rep
SELECT 
  sr.rep_id,
  sr.name AS rep_name,
  COUNT(l.lead_id) AS total_leads
FROM sales_reps sr
LEFT JOIN leads l ON sr.rep_id = l.rep_id
GROUP BY sr.rep_id, sr.name;

SELECT 
  AVG(DATEDIFF(converted_date, lead_date)) AS avg_conversion_days
FROM leads
WHERE converted = TRUE;

SELECT 
  sr.rep_id,
  sr.name AS rep_name,
  COUNT(l.lead_id) AS deals_closed
FROM sales_reps sr
JOIN leads l ON sr.rep_id = l.rep_id
WHERE l.converted = TRUE
GROUP BY sr.rep_id, sr.name
HAVING COUNT(l.lead_id) > 5;
-- d. INNER JOIN reps and leads
SELECT 
  sr.name AS rep_name,
  l.lead_id,
  l.lead_date,
  l.converted
FROM sales_reps sr
INNER JOIN leads l ON sr.rep_id = l.rep_id;
SELECT 
  c.client_id,
  c.name AS client_name,
  sr.rep_id,
  sr.name AS rep_name
FROM clients c
RIGHT JOIN sales_reps sr ON c.rep_id = sr.rep_id;
SELECT 
  r1.name AS rep1,
  r2.name AS rep2,
  r1.region
FROM sales_reps r1
JOIN sales_reps r2 
  ON r1.region = r2.region AND r1.rep_id < r2.rep_id;
  