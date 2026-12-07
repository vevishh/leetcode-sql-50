-- Write your PostgreSQL query statement below
SELECT uni.unique_id, e.name
FROM employees as e
LEFT JOIN EmployeeUNI as uni ON e.id = uni.id; 