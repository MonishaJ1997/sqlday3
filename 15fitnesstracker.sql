CREATE DATABASE fitness_db;
USE fitness_db;

CREATE TABLE trainers (
  trainer_id INT PRIMARY KEY,
  name VARCHAR(100),
  specialty VARCHAR(100)
);

CREATE TABLE users (
  user_id INT PRIMARY KEY,
  name VARCHAR(100),
  trainer_id INT,
  FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);
CREATE TABLE goals (
  goal_id INT PRIMARY KEY,
  user_id INT,
  goal_type VARCHAR(100),
  target_value INT,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE workouts (
  workout_id INT PRIMARY KEY,
  user_id INT,
  workout_date DATE,
  calories_burned INT,
  duration_minutes INT,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);INSERT INTO trainers VALUES
(1, 'Alex', 'Strength'),
(2, 'Maya', 'Cardio'),
(3, 'Rahul', 'Yoga');
INSERT INTO users VALUES
(1, 'Alice', 1),
(2, 'Bob', 2),
(3, 'Charlie', 1),
(4, 'Diana', 3),
(5, 'Ethan', NULL);

INSERT INTO goals VALUES
(1, 1, 'Weight Loss', 5),
(2, 2, 'Muscle Gain', 3),
(3, 3, 'Weight Loss', 4),
(4, 4, 'Flexibility', 2),
(5, 5, 'Weight Loss', 6);
INSERT INTO workouts VALUES
(1, 1, '2025-07-01', 300, 30),
(2, 1, '2025-07-02', 320, 35),
(3, 2, '2025-07-01', 500, 45),
(4, 2, '2025-07-02', 450, 40),
(5, 3, '2025-07-01', 280, 25),
(6, 3, '2025-07-03', 290, 30),
(7, 3, '2025-07-04', 270, 28),
(8, 3, '2025-07-05', 310, 32),
(9, 3, '2025-07-06', 300, 30),
(10, 3, '2025-07-07', 310, 31),
(11, 3, '2025-07-08', 320, 33),
(12, 3, '2025-07-09', 300, 30),
(13, 3, '2025-07-10', 280, 29),
(14, 3, '2025-07-11', 290, 30),
(15, 4, '2025-07-01', 200, 20);
SELECT 
  ROUND(AVG(calories_burned), 2) AS avg_calories_burned
FROM workouts;

INSERT INTO workouts VALUES
(1, 1, '2025-07-01', 300, 30),
(2, 1, '2025-07-02', 320, 35),
(3, 2, '2025-07-01', 500, 45),
(4, 2, '2025-07-02', 450, 40),
(5, 3, '2025-07-01', 280, 25),
(6, 3, '2025-07-03', 290, 30),
(7, 3, '2025-07-04', 270, 28),
(8, 3, '2025-07-05', 310, 32),
(9, 3, '2025-07-06', 300, 30),
(10, 3, '2025-07-07', 310, 31),
(11, 3, '2025-07-08', 320, 33),
(12, 3, '2025-07-09', 300, 30),
(13, 3, '2025-07-10', 280, 29),
(14, 3, '2025-07-11', 290, 30),
(15, 4, '2025-07-01', 200, 20);
INSERT INTO workouts VALUES
(1, 1, '2025-07-01', 300, 30),
(2, 1, '2025-07-02', 320, 35),
(3, 2, '2025-07-01', 500, 45),
(4, 2, '2025-07-02', 450, 40),
(5, 3, '2025-07-01', 280, 25),
(6, 3, '2025-07-03', 290, 30),
(7, 3, '2025-07-04', 270, 28),
(8, 3, '2025-07-05', 310, 32),
(9, 3, '2025-07-06', 300, 30),
(10, 3, '2025-07-07', 310, 31),
(11, 3, '2025-07-08', 320, 33),
(12, 3, '2025-07-09', 300, 30),
(13, 3, '2025-07-10', 280, 29),
(14, 3, '2025-07-11', 290, 30),
(15, 4, '2025-07-01', 200, 20);
INSERT INTO workouts VALUES
(1, 1, '2025-07-01', 300, 30),
(2, 1, '2025-07-02', 320, 35),
(3, 2, '2025-07-01', 500, 45),
(4, 2, '2025-07-02', 450, 40),
(5, 3, '2025-07-01', 280, 25),
(6, 3, '2025-07-03', 290, 30),
(7, 3, '2025-07-04', 270, 28),
(8, 3, '2025-07-05', 310, 32),
(9, 3, '2025-07-06', 300, 30),
(10, 3, '2025-07-07', 310, 31),
(11, 3, '2025-07-08', 320, 33),
(12, 3, '2025-07-09', 300, 30),
(13, 3, '2025-07-10', 280, 29),
(14, 3, '2025-07-11', 290, 30),
(15, 4, '2025-07-01', 200, 20);
SELECT 
  u.name,
  COUNT(w.workout_id) AS total_sessions
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(w.workout_id) > 10;

SELECT 
  u.name,
  COUNT(w.workout_id) AS total_sessions
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(w.workout_id) > 10;
SELECT 
  u.name AS user_name,
  w.workout_date,
  w.calories_burned,
  w.duration_minutes
FROM users u
INNER JOIN workouts w ON u.user_id = w.user_id;

SELECT 
  t.trainer_id,
  t.name AS trainer_name,
  u.user_id,
  u.name AS user_name
FROM trainers t
LEFT JOIN users u ON t.trainer_id = u.trainer_id;

SELECT 
  u1.name AS user1,
  u2.name AS user2,
  g1.goal_type
FROM goals g1
JOIN goals g2 
  ON g1.goal_type = g2.goal_type AND g1.user_id < g2.user_id
JOIN users u1 ON g1.user_id = u1.user_id
JOIN users u2 ON g2.user_id = u2.user_id;
