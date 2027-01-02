-- Exercise 15: Aggregate functions
SELECT COUNT(*) AS movie_count FROM movies;
SELECT ROUND(AVG(rating), 2) AS average_rating FROM movies;
SELECT MIN(year) AS earliest_year, MAX(year) AS latest_year FROM movies;
SELECT SUM(length_minutes) AS total_runtime_minutes FROM movies;

-- COUNT(*) counts rows. COUNT(column) ignores NULL values in that column.
