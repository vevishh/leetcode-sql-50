
WITH cte AS 
(SELECT d.name as department, e.name as employee , e.salary as sal,
DENSE_RANK() OVER(PARTITION BY d.name ORDER BY e.salary DESC) as dnrk
FROM employee as e
JOIN department as d
ON e.departmentid = d.id
)
SELECT department AS "Department", employee as "Employee", sal as "Salary"
FROM cte
WHERE dnrk = 1;