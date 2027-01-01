-- Exercise 13: Join three tables
-- Show student, course, and score for each enrollment.
SELECT
    s.student_name,
    c.course_name,
    e.score
FROM enrollments AS e
INNER JOIN students AS s
    ON e.student_id = s.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id
ORDER BY s.student_name, c.course_name;
