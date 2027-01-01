-- Write your PostgreSQL query statement below
SELECT m.employee_id, m.name,COUNT(e.reports_to)as reports_count,ROUND(AVG( e.age),0) as average_age
FROM employees as e 
JOIN employees as m
ON e.reports_to = m.employee_id
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id;