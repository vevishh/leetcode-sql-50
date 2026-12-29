-- Write your PostgreSQL query statement below
SELECT  m.name
FROM employee as e
JOIN employee as m
ON e.managerid = m.id
GROUP BY m.id, m.name
HAVING COUNT(*) >= 5;