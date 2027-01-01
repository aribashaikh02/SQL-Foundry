-- Exercise 14: Self join
-- Match employees with their managers.
SELECT
    employee.employee_name AS employee,
    manager.employee_name AS manager
FROM employees AS employee
LEFT JOIN employees AS manager
    ON employee.manager_id = manager.employee_id;

-- A self join joins a table to itself using different aliases.
