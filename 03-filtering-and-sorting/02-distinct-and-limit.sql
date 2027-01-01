-- Exercise 09: DISTINCT and LIMIT
-- List each genre once.
SELECT DISTINCT genre
FROM movies
ORDER BY genre;

-- Show the three highest-rated movies.
SELECT title, rating
FROM movies
ORDER BY rating DESC
LIMIT 3;
