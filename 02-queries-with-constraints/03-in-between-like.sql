-- Exercise 06: IN, BETWEEN, LIKE
-- IN: match any value in a list.
SELECT title, genre
FROM movies
WHERE genre IN ('Sci-Fi', 'Adventure');

-- BETWEEN includes both endpoints.
SELECT title, year
FROM movies
WHERE year BETWEEN 2000 AND 2010;

-- LIKE: % matches zero or more characters; _ matches exactly one.
SELECT title
FROM movies
WHERE title LIKE 'The%';

-- Find titles containing the word 'Toy'.
SELECT title
FROM movies
WHERE title LIKE '%Toy%';
