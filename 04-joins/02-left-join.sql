-- Exercise 12: LEFT JOIN
-- List every student, including students with no enrollment.
SELECT s.student_name, e.course_id
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id;

-- LEFT JOIN keeps every row from the left table.
