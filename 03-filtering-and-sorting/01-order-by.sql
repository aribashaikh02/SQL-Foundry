-- Exercise 08: ORDER BY
-- Highest-rated movies first; title breaks ties alphabetically.
SELECT title, rating
FROM movies
ORDER BY rating DESC, title ASC;

-- Oldest movies first.
SELECT title, year
FROM movies
ORDER BY year ASC;
