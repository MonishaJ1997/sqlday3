CREATE DATABASE it_support_db;
USE it_support_db;

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  name VARCHAR(100),
  company VARCHAR(100)
);

CREATE TABLE technicians (
  technician_id INT PRIMARY KEY,
  name VARCHAR(100),
  expertise VARCHAR(100)
);
CREATE TABLE tickets (
  ticket_id INT PRIMARY KEY,
  client_id INT,
  technician_id INT,
  issue_type VARCHAR(100),
  raised_date DATE,
  resolved_date DATE,
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (technician_id) REFERENCES technicians(technician_id)
);
-- Technicians
INSERT INTO technicians VALUES
(1, 'Alice', 'Network'),
(2, 'Bob', 'Hardware'),
(3, 'Charlie', 'Software'),
(4, 'Diana', 'Security');

-- Clients
INSERT INTO clients VALUES
(1, 'Client A', 'TechCorp'),
(2, 'Client B', 'InnovateX'),
(3, 'Client C', 'AlphaTech');

INSERT INTO tickets VALUES
(1, 1, 1, 'Internet Issue', '2025-07-01', '2025-07-02'),
(2, 1, 1, 'Router Reset', '2025-07-03', '2025-07-03'),
(3, 2, 2, 'Hardware Repair', '2025-07-04', '2025-07-06'),
(4, 2, 2, 'Device Overheating', '2025-07-05', '2025-07-06'),
(5, 3, 3, 'Software Crash', '2025-07-07', '2025-07-08'),
(6, 1, 3, 'Login Issue', '2025-07-08', '2025-07-09'),
(7, 2, 4, 'Firewall Setup', '2025-07-08', '2025-07-09'),
(8, 3, 3, 'App Bug', '2025-07-09', '2025-07-11'),
(9, 2, 1, 'Switch Problem', '2025-07-10', '2025-07-11'),
(10, 2, 1, 'Cable Fault', '2025-07-11', '2025-07-12'),
(11, 3, 1, 'Connection Drop', '2025-07-12', '2025-07-13'),
(12, 1, 1, 'Bandwidth Issue', '2025-07-13', '2025-07-14'),
(13, 1, 1, 'Slow Network', '2025-07-15', '2025-07-15'),
(14, 1, 1, 'DNS Error', '2025-07-16', '2025-07-17');
SELECT 
  t.name AS technician_name,
  COUNT(k.ticket_id) AS total_tickets
FROM technicians t
JOIN tickets k ON t.technician_id = k.technician_id
GROUP BY t.technician_id, t.name;

SELECT 
  ROUND(AVG(DATEDIFF(resolved_date, raised_date)), 2) AS avg_resolution_days
FROM tickets;

SELECT 
  t.name AS technician_name,
  COUNT(k.ticket_id) AS tickets_handled
FROM technicians t
JOIN tickets k ON t.technician_id = k.technician_id
GROUP BY t.technician_id, t.name
HAVING COUNT(k.ticket_id) > 10;

SELECT 
  k.ticket_id,
  t.name AS technician,
  k.issue_type,
  k.raised_date,
  k.resolved_date
FROM tickets k
JOIN technicians t ON k.technician_id = t.technician_id;

SELECT 
  c.client_id,
  c.name AS client_name,
  k.ticket_id,
  k.issue_type
FROM clients c
LEFT JOIN tickets k ON c.client_id = k.client_id;

SELECT 
  t1.ticket_id AS ticket1,
  t2.ticket_id AS ticket2,
  t1.issue_type
FROM tickets t1
JOIN tickets t2 
  ON t1.issue_type = t2.issue_type 
  AND t1.ticket_id < t2.ticket_id;

