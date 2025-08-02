-- 1. Create Database
CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    salary DECIMAL(10,2),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);
-- 4. Insert Sample Departments
INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'Engineering'),
(4, 'Marketing'),
(5, 'Support');
-- 5. Insert Sample Employees
INSERT INTO employees (emp_id, emp_name, salary, dept_id, manager_id) VALUES
(101, 'Alice', 60000, 1, NULL),     -- Manager
(102, 'Bob', 50000, 1, 101),
(103, 'Charlie', 55000, 1, 101),
(104, 'David', 75000, 2, NULL),     -- Manager
(105, 'Eva', 48000, 2, 104),
(106, 'Frank', 47000, 2, 104),
(107, 'Grace', 80000, 3, NULL),     -- Manager
(108, 'Heidi', 72000, 3, 107),
(109, 'Ivan', 69000, 3, 107),
(110, 'Judy', 68000, 3, 107),
(111, 'Mallory', 67000, 3, 107),
(112, 'Niaj', 66000, 3, 107),
(113, 'Oscar', 64000, 4, NULL);     -- Only employee in Marketing
-- Note: No employees in Support (dept_id = 5)

SELECT 
    d.dept_name,
    AVG(e.salary) AS average_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;
SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) > 5;
SELECT 
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;
SELECT 
    d.dept_name,
    e.emp_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;
-- 11. SELF JOIN: Employees With Their Manager Names
SELECT 
    e1.emp_name AS employee,
    e2.emp_name AS manager
FROM employees e1
LEFT JOIN employees e2 ON e1.manager_id = e2.emp_id;
