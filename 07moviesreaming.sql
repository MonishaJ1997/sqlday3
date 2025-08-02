DROP DATABASE IF EXISTS movie_db;
CREATE DATABASE movie_db;
USE movie_db;

CREATE TABLE users (
  user_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);
CREATE TABLE subscriptions (
  subscription_id INT PRIMARY KEY,
  user_id INT,
  plan VARCHAR(50),
  start_date DATE,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE movies (
  movie_id INT PRIMARY KEY,
  title VARCHAR(100),
  genre VARCHAR(50),
  duration INT -- duration in minutes
);
CREATE TABLE views (
  view_id INT PRIMARY KEY,
  user_id INT,
  movie_id INT,
  watch_time INT, -- minutes watched
  view_date DATE,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
-- Users
INSERT INTO users VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com'),
(4, 'David', 'david@example.com');
INSERT INTO subscriptions VALUES
(1, 1, 'Premium', '2025-07-01'),
(2, 2, 'Standard', '2025-07-05'),
(3, 3, 'Premium', '2025-07-10'),
(4, 4, 'Basic', '2025-07-12');
INSERT INTO movies VALUES
(1, 'Inception', 'Sci-Fi', 148),
(2, 'Titanic', 'Romance', 195),
(3, 'The Matrix', 'Sci-Fi', 136),
(4, 'Coco', 'Animation', 105),
(5, 'Joker', 'Drama', 122);
INSERT INTO views VALUES
(1, 1, 1, 120, '2025-07-15'),
(2, 2, 1, 130, '2025-07-16'),
(3, 3, 2, 195, '2025-07-17'),
(4, 1, 3, 136, '2025-07-18'),
(5, 2, 4, 100, '2025-07-19'),
(6, 3, 1, 148, '2025-07-20'),
(7, 4, 5, 122, '2025-07-21'),
(8, 1, 1, 148, '2025-07-22'),
(9, 2, 1, 110, '2025-07-23'),
(10, 3, 1, 130, '2025-07-24'),
(11, 1, 1, 120, '2025-07-25'),
(12, 1, 1, 140, '2025-07-26');
-- a. Total views per movie
SELECT 
  m.movie_id,
  m.title,
  COUNT(v.view_id) AS total_views
FROM movies m
LEFT JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.movie_id, m.title;
SELECT 
  m.genre,
  AVG(v.watch_time) AS avg_watch_time
FROM views v
JOIN movies m ON v.movie_id = m.movie_id
GROUP BY m.genre;

-- c. Movies with more than 5 views (HAVING)
SELECT 
  m.movie_id,
  m.title,
  COUNT(v.view_id) AS total_views
FROM movies m
JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(v.view_id) > 5;
SELECT 
  v.view_id,
  v.user_id,
  m.title,
  m.genre,
  v.watch_time
FROM views v
INNER JOIN movies m ON v.movie_id = m.movie_id;
-- e. LEFT JOIN: users and subscriptions
SELECT 
  u.user_id,
  u.name,
  s.plan,
  s.start_date
FROM users u
LEFT JOIN subscriptions s ON u.user_id = s.user_id;
SELECT 
  u1.name AS user1,
  u2.name AS user2,
  s1.plan
FROM subscriptions s1
JOIN subscriptions s2 
  ON s1.plan = s2.plan AND s1.user_id < s2.user_id
JOIN users u1 ON s1.user_id = u1.user_id
JOIN users u2 ON s2.user_id = u2.user_id;
