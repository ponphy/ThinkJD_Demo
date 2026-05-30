CREATE DATABASE IF NOT EXISTS thinkjdbc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE thinkjdbc;

DROP TABLE IF EXISTS jd_gold;
DROP TABLE IF EXISTS jd_user;

CREATE TABLE jd_user (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(64) DEFAULT NULL,
  age TINYINT DEFAULT NULL,
  weight FLOAT DEFAULT NULL,
  sex TINYINT DEFAULT NULL,
  time INT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE jd_gold (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  gold INT DEFAULT NULL,
  type TINYINT DEFAULT NULL,
  time INT DEFAULT NULL,
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO jd_user (id, name, age, weight, sex, time) VALUES
  (1, 'Alice', 20, 55.5, 0, 1609459200),
  (2, 'Bob', 25, 70.0, 1, 1609459201),
  (3, 'Carol', 30, 60.0, 0, 1609459202),
  (4, 'Dave', 35, 80.0, 1, 1609459203),
  (5, 'Eve', 28, 65.0, 0, 1609459204),
  (6, 'Tom', 22, 72.0, 1, 1609459205),
  (7, 'Grace', 27, 58.0, 0, 1609459206),
  (8, 'Henry', 32, 85.0, 1, 1609459207),
  (9, 'Ivy', 24, 52.0, 0, 1609459208),
  (10, 'Jack', 29, 78.0, 1, 1609459209),
  (11, 'Kate', 26, 63.0, 0, 1609459210),
  (12, 'Leo', 31, 88.0, 1, 1609459211);

INSERT INTO jd_gold (user_id, gold, type, time) VALUES
  (1, 10, 0, 1609459200),
  (2, 20, 0, 1609459201),
  (3, 15, 0, 1609459202),
  (4, 25, 0, 1609459203),
  (5, 30, 0, 1609459204),
  (6, 12, 0, 1609459205),
  (7, 18, 0, 1609459206),
  (8, 22, 0, 1609459207),
  (9, 8, 0, 1609459208),
  (10, 40, 0, 1609459209);
