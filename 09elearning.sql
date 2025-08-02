CREATE DATABASE elearning_db;
USE elearning_db;
CREATE TABLE users (
  user_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);
CREATE TABLE instructors (
  instructor_id INT PRIMARY KEY,
  name VARCHAR(100),
  expertise VARCHAR(100)
);
CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  title VARCHAR(100),
  instructor_id INT,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
  enrollment_id INT PRIMARY KEY,
  user_id INT,
  course_id INT,
  completed BOOLEAN,
  enrollment_date DATE,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO users VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com'),
(4, 'David', 'david@example.com'),
(5, 'Eva', 'eva@example.com');
INSERT INTO instructors VALUES
(1, 'Dr. Smith', 'Data Science'),
(2, 'Ms. Jones', 'Web Development');
-- Courses
INSERT INTO courses VALUES
(101, 'Python for Beginners', 1),
(102, 'Advanced SQL', 1),
(103, 'HTML & CSS Basics', 2),
(104, 'React Frontend', 2),
(105, 'JavaScript Essentials', 2);

INSERT INTO enrollments VALUES
(1, 1, 101, TRUE, '2025-07-01'),
(2, 2, 101, TRUE, '2025-07-02'),
(3, 3, 101, TRUE, '2025-07-03'),
(4, 4, 101, FALSE, '2025-07-04'),
(5, 5, 101, TRUE, '2025-07-05'),
(6, 1, 102, TRUE, '2025-07-06'),
(7, 2, 102, TRUE, '2025-07-07'),
(8, 3, 102, FALSE, '2025-07-08'),
(9, 1, 103, TRUE, '2025-07-09'),
(10, 2, 103, TRUE, '2025-07-10'),
(11, 4, 103, FALSE, '2025-07-11'),
(12, 5, 104, FALSE, '2025-07-12'),
(13, 1, 104, FALSE, '2025-07-13'),
(14, 2, 105, TRUE, '2025-07-14'),
(15, 3, 105, TRUE, '2025-07-15'),
(16, 4, 105, TRUE, '2025-07-16'),
(17, 5, 105, FALSE, '2025-07-17');
INSERT INTO enrollments (enrollment_id, user_id, course_id, completed, enrollment_date)
SELECT 17 + id, FLOOR(1 + (RAND() * 5)), 101, TRUE, '2025-07-18'
FROM (SELECT 1 AS id UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
      SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 
) AS x;

-- a. Total enrollments per course
SELECT 
  c.course_id,
  c.title,
  COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title;
SELECT 
  i.instructor_id,
  i.name AS instructor_name,
  ROUND(AVG(e.completed)*100, 2) AS avg_completion_rate_percent
FROM instructors i
JOIN courses c ON i.instructor_id = c.instructor_id
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY i.instructor_id, i.name;
-- c. Courses with more than 20 completions
SELECT 
  c.course_id,
  c.title,
  COUNT(e.enrollment_id) AS total_completions
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.completed = TRUE
GROUP BY c.course_id, c.title
HAVING total_completions > 20;

SELECT 
  u.user_id,
  u.name AS user_name,
  c.title AS course_title,
  e.completed
FROM users u
JOIN enrollments e ON u.user_id = e.user_id
JOIN courses c ON e.course_id = c.course_id;
SELECT 
  c.course_id,
  c.title,
  e.enrollment_id
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;
SELECT 
  u1.name AS user1,
  u2.name AS user2,
  c.title AS shared_course
FROM enrollments e1
JOIN enrollments e2 
  ON e1.course_id = e2.course_id 
  AND e1.completed = 1 
  AND e2.completed = 1 
  AND e1.user_id < e2.user_id
JOIN users u1 ON e1.user_id = u1.user_id
JOIN users u2 ON e2.user_id = u2.user_id
JOIN courses c ON e1.course_id = c.course_id;
