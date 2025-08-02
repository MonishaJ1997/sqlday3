CREATE DATABASE university_db;
USE university_db;
-- Create Tables
CREATE TABLE students (
  student_id INT PRIMARY KEY,
  name VARCHAR(100)
);
CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  course_name VARCHAR(100)
);
CREATE TABLE teachers (
  teacher_id INT PRIMARY KEY,
  name VARCHAR(100),
  course_id INT,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
CREATE TABLE enrollments (
  enrollment_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  grade INT,
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO students VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');
INSERT INTO courses VALUES 
(101, 'Math'),
(102, 'Physics'),
(103, 'Chemistry');
INSERT INTO teachers VALUES 
(1, 'Mr. Smith', 101),
(2, 'Mrs. Johnson', 102);

INSERT INTO enrollments VALUES 
(1, 1, 101, 80),
(2, 2, 101, 70),
(3, 1, 102, 85),
(4, 3, 102, 85);-- 1. RIGHT JOIN: Show courses never enrolled in
SELECT c.course_id, c.course_name, e.enrollment_id
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id
WHERE e.enrollment_id IS NULL;
-- 2. Count enrollments per course
SELECT c.course_id, c.course_name, COUNT(e.student_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
-- 3. Average grade per course
SELECT c.course_id, c.course_name, AVG(e.grade) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
-- 4. HAVING: Courses with average grade > 75
SELECT c.course_id, c.course_name, AVG(e.grade) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.grade) > 75;-- 5. INNER JOIN students and their course grades
SELECT s.student_id, s.name AS student_name, c.course_name, e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;
SELECT c.course_id, c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.course_id IS NULL;
SELECT 
  s1.name AS student1, 
  s2.name AS student2, 
  e1.course_id, 
  e1.grade
FROM enrollments e1
JOIN enrollments e2 ON 
  e1.course_id = e2.course_id AND 
  e1.grade = e2.grade AND 
  e1.student_id < e2.student_id
JOIN students s1 ON e1.student_id = s1.student_id
JOIN students s2 ON e2.student_id = s2.student_id;
