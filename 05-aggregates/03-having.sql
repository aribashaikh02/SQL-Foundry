-- Exercise 17: HAVING
-- Show genres with at least three movies.
SELECT genre, COUNT(*) AS movie_count
FROM movies
GROUP BY genre
HAVING COUNT(*) >= 3;

-- WHERE filters rows before grouping; HAVING filters groups after grouping.
