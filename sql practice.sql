-- See which databases you have
SHOW DATABASES;

-- Creating database
-- CREATE DATABASE practicedb;
CREATE DATABASE IF NOT EXISTS practicedb;

-- Use a specific database
USE practicedb;

-- Show tables from that database
SHOW TABLES;

-- Create tables
CREATE TABLE IF NOT EXISTS people (
	p_id INTEGER PRIMARY KEY,
    p_name VARCHAR(255),
    p_age INTEGER,
    p_height FLOAT
);

-- Select all columns
SELECT * FROM people;

-- Add values to columns
-- INSERT INTO people (p_id, p_name) VALUES (1, 'MIKE');
-- INSERT INTO people VALUES (2, 'John', 78, 180);
INSERT INTO people (p_id, p_name, p_age, p_height) VALUES
(3, 'Anna', 28, 180),
(4, 'Bob', 38, 178),
(5, 'Kate', 48, 182),
(6, 'James', 55, 183),
(7, 'Samuel', 38, 181),
(8, 'Lisa', 28, 177);

-- Select column/Values
SELECT p_name, p_age FROM people 
WHERE p_age > 40;

SELECT p_name, p_age FROM people 
WHERE p_age <> 40;

SELECT p_name, p_age FROM people 
WHERE p_age IS NOT NULL;

SELECT p_name, p_age FROM people 
WHERE p_height > 180 OR p_age > 40;

-- Update Values
UPDATE people SET p_age = 30 WHERE p_id =1;

UPDATE people SET p_height = 179 WHERE p_id =1;

SET SQL_SAFE_UPDATES = 0;

-- Delete Values
DELETE FROM people WHERE p_name = 'James';

SELECT * FROM people;

INSERT INTO people (p_id, p_name, p_height) VALUES (9, 'James', 178.23);

-- Modify column
ALTER TABLE people MODIFY COLUMN p_height INTEGER;
ALTER TABLE people RENAME COLUMN p_height TO p_size;
ALTER TABLE people RENAME COLUMN p_size TO p_height;

ALTER TABLE people ADD COLUMN p_weight FLOAT;

ALTER TABLE people DROP COLUMN p_weight;

-- Delete all values or the table itself
-- TRUNCATE TABLE people (delete all data from the table)
-- DROP TABLE IF EXISTS people (delete the table)
