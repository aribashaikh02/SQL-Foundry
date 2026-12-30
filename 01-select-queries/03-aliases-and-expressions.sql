-- Exercise 03: Aliases and expressions
-- Task 1: Display title and runtime in hours (rounded to 2 decimal places).
SELECT
    title,
    ROUND(length_minutes / 60.0, 2) AS runtime_hours
FROM movies;

-- Task 2: Give the year column a readable output name.
SELECT title, year AS release_year
FROM movies;

-- AS changes the output label; it does not rename the stored column.
