-- Write your PostgreSQL query statement below
SELECT e.employee_id
FROM employees as e
LEFT JOIN salaries as s
ON e.employee_id = s.employee_id 
WHERE s.salary IS NULL

UNION 

SELECT s.employee_id
FROM salaries as s
LEFT JOIN employees as e
ON e.employee_id = s.employee_id 
WHERE e.name IS NULL
ORDER BY employee_id


