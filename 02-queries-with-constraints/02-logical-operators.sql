-- Exercise 05: AND, OR, NOT
-- Animation movies released after 2000.
SELECT title, year, genre
FROM movies
WHERE genre = 'Animation' AND year > 2000;

-- Movies that are either Sci-Fi or Adventure.
SELECT title, genre
FROM movies
WHERE genre = 'Sci-Fi' OR genre = 'Adventure';

-- Movies that are not Animation.
SELECT title, genre
FROM movies
WHERE NOT genre = 'Animation';

-- Use parentheses when mixing AND and OR to make intended logic explicit.
