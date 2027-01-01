-- Exercise 04: WHERE and comparison operators
-- Movies released after 2005.
SELECT title, year
FROM movies
WHERE year > 2005;

-- Movies with a rating of at least 8.0.
SELECT title, rating
FROM movies
WHERE rating >= 8.0;

-- Comparison operators: =, != (or <>), >, <, >=, <=.
