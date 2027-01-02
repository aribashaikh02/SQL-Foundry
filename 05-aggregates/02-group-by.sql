-- Exercise 16: GROUP BY
-- Count movies in each genre.
SELECT genre, COUNT(*) AS movie_count
FROM movies
GROUP BY genre
ORDER BY movie_count DESC;

-- Average salary by department.
SELECT department_id, ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department_id;
