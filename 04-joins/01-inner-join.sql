-- Exercise 11: INNER JOIN
-- Show each enrollment with the student's name.
SELECT s.student_name, e.course_id, e.score
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id;

-- INNER JOIN returns rows with matching keys in both tables.
