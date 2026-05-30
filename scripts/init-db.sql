CREATE DATABASE IF NOT EXISTS thinkjdbc DEFAULT CHARSET utf8mb4;
USE thinkjdbc;

CREATE TABLE IF NOT EXISTS jd_user (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  age TINYINT,
  weight FLOAT,
  sex TINYINT,
  time INT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS jd_gold (
  user_id BIGINT,
  gold INT,
  type INT,
  time BIGINT
) ENGINE=InnoDB;

INSERT INTO jd_user (id, name, age, weight, sex, time) VALUES
(1, 'Alice', 20, 55.5, 1, 1000),
(2, 'Bob', 25, 70.0, 1, 1001),
(3, 'Carol', 30, 60.0, 0, 1002),
(4, 'Dave', 22, 65.0, 1, 1003),
(5, 'Tom', 28, 75.0, 1, 1004),
(6, 'Eve', 19, 50.0, 0, 1005),
(7, 'Frank', 35, 80.0, 1, 1006),
(8, 'Grace', 27, 58.0, 0, 1007),
(9, 'Henry', 40, 90.0, 1, 1008),
(10, 'Ivy', 24, 62.0, 0, 1009)
ON DUPLICATE KEY UPDATE name=VALUES(name);

INSERT INTO jd_gold (user_id, gold, type, time) VALUES
(1, 100, 1, 2000),
(2, 200, 1, 2001),
(3, 150, 0, 2002),
(4, 300, 1, 2003),
(5, 250, 1, 2004)
ON DUPLICATE KEY UPDATE gold=VALUES(gold);
