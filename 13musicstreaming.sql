CREATE DATABASE music_db;
USE music_db;

CREATE TABLE artists (
  artist_id INT PRIMARY KEY,
  name VARCHAR(100)
);

CREATE TABLE songs (
  song_id INT PRIMARY KEY,
  title VARCHAR(100),
  artist_id INT,
  genre VARCHAR(50),
  duration INT, -- duration in seconds
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);
CREATE TABLE listeners (
  listener_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);CREATE TABLE plays (
  play_id INT PRIMARY KEY,
  song_id INT,
  listener_id INT,
  play_date DATE,
  FOREIGN KEY (song_id) REFERENCES songs(song_id),
  FOREIGN KEY (listener_id) REFERENCES listeners(listener_id)
);
INSERT INTO artists VALUES
(1, 'A.R. Rahman'),
(2, 'Taylor Swift'),
(3, 'Ed Sheeran');
INSERT INTO songs VALUES
(1, 'Tum Tak', 1, 'Romantic', 240),
(2, 'Shape of You', 3, 'Pop', 210),
(3, 'Love Story', 2, 'Pop', 200),
(4, 'Perfect', 3, 'Romantic', 250),
(5, 'Blank Space', 2, 'Pop', 220);
INSERT INTO listeners VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com'),
(4, 'Diana', 'diana@example.com');

-- Plays
INSERT INTO plays VALUES
(1, 1, 1, '2025-07-01'),
(2, 2, 2, '2025-07-01'),
(3, 2, 3, '2025-07-02'),
(4, 3, 4, '2025-07-03'),
(5, 1, 2, '2025-07-04'),
(6, 4, 3, '2025-07-05'),
(7, 2, 1, '2025-07-06'),
(8, 2, 1, '2025-07-07'),
(9, 2, 2, '2025-07-08'),
(10, 2, 3, '2025-07-09'),
(11, 2, 4, '2025-07-10'),
(12, 2, 1, '2025-07-11'),
(13, 5, 1, '2025-07-11');INSERT INTO plays (play_id, song_id, listener_id, play_date)
SELECT 13 + id, 2, FLOOR(1 + (RAND() * 4)), '2025-07-12'
FROM (SELECT 1 AS id UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
      SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 
      UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 
      UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20) AS x;
      