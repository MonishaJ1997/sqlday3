CREATE DATABASE realestate_db;
USE realestate_db;
CREATE TABLE agents (
  agent_id INT PRIMARY KEY,
  name VARCHAR(100),
  area VARCHAR(100)
);

CREATE TABLE properties (
  property_id INT PRIMARY KEY,
  agent_id INT,
  location VARCHAR(100),
  price DECIMAL(12,2),
  type VARCHAR(50),
  FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);

CREATE TABLE inquiries (
  inquiry_id INT PRIMARY KEY,
  property_id INT,
  client_id INT,
  inquiry_date DATE,
  FOREIGN KEY (property_id) REFERENCES properties(property_id),
  FOREIGN KEY (client_id) REFERENCES clients(client_id)
);
INSERT INTO agents VALUES
(1, 'Agent A', 'Chennai'),
(2, 'Agent B', 'Mumbai'),
(3, 'Agent C', 'Chennai'),
(4, 'Agent D', 'Delhi');

-- Propertiesv

INSERT INTO properties VALUES
(1, 1, 'Chennai', 6000000.00, 'Apartment'),
(2, 1, 'Chennai', 7500000.00, 'Villa'),
(3, 2, 'Mumbai', 12000000.00, 'Flat'),
(4, 2, 'Mumbai', 9500000.00, 'Villa'),
(5, 3, 'Chennai', 5000000.00, 'Apartment'),
(6, 4, 'Delhi', 7000000.00, 'Penthouse');

INSERT INTO clients VALUES
(1, 'Client X', 'x@example.com'),
(2, 'Client Y', 'y@example.com'),
(3, 'Client Z', 'z@example.com');

INSERT INTO inquiries VALUES
(1, 1, 1, '2025-07-01'),
(2, 2, 1, '2025-07-02'),
(3, 3, 2, '2025-07-03'),
(4, 3, 3, '2025-07-03'),
(5, 4, 1, '2025-07-04'),
(6, 1, 2, '2025-07-05'),
(7, 2, 2, '2025-07-06'),
(8, 2, 3, '2025-07-06'),
(9, 5, 1, '2025-07-07'),
(10, 5, 3, '2025-07-08'),
(11, 5, 2, '2025-07-09'),
(12, 1, 3, '2025-07-10'),
(13, 1, 3, '2025-07-11'),
(14, 1, 3, '2025-07-12'),
(15, 1, 3, '2025-07-13'),
(16, 1, 3, '2025-07-14'),
(17, 1, 3, '2025-07-15'),
(18, 1, 3, '2025-07-16'),
(19, 1, 3, '2025-07-17'),
(20, 1, 3, '2025-07-18'),
(21, 1, 3, '2025-07-19'),
(22, 1, 3, '2025-07-20');
SELECT 
  a.name AS agent_name,
  COUNT(p.property_id) AS total_properties
FROM agents a
JOIN properties p ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.name;
SELECT 
  location,
  ROUND(AVG(price), 2) AS avg_price
FROM properties
GROUP BY location;

SELECT 
  a.name AS agent_name,
  COUNT(i.inquiry_id) AS total_inquiries
FROM agents a
JOIN properties p ON a.agent_id = p.agent_id
JOIN inquiries i ON p.property_id = i.property_id
GROUP BY a.agent_id, a.name
HAVING COUNT(i.inquiry_id) > 20;

SELECT 
  i.inquiry_id,
  c.name AS client_name,
  a.name AS agent_name,
  p.location,
  p.type,
  i.inquiry_date
FROM inquiries i
JOIN properties p ON i.property_id = p.property_id
JOIN agents a ON p.agent_id = a.agent_id
JOIN clients c ON i.client_id = c.client_id;

SELECT 
  a1.name AS agent1,
  a2.name AS agent2,
  a1.area
FROM agents a1
JOIN agents a2 
  ON a1.area = a2.area AND a1.agent_id < a2.agent_id;

SELECT 
  a1.name AS agent1,
  a2.name AS agent2,
  a1.area
FROM agents a1
JOIN agents a2 
  ON a1.area = a2.area AND a1.agent_id < a2.agent_id;
