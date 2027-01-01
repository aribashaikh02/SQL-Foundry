-- Exercise 07: NULL values
-- Find students whose email is missing.
SELECT student_name
FROM students
WHERE email IS NULL;

-- Find employees without a department.
SELECT employee_name
FROM employees
WHERE department_id IS NULL;

-- Correct: IS NULL / IS NOT NULL.
-- Incorrect: column = NULL (NULL is not compared with =).
