-- Exercise 10: CASE and COALESCE
-- CASE returns a value based on conditions.
SELECT
    title,
    rating,
    CASE
        WHEN rating >= 8.0 THEN 'Highly rated'
        WHEN rating >= 7.5 THEN 'Good'
        ELSE 'Other'
    END AS rating_category
FROM movies;

-- COALESCE returns the first non-NULL argument.
SELECT
    student_name,
    COALESCE(city, 'City not provided') AS city_display
FROM students;
