-- Write your PostgreSQL query statement below

WITH drank AS(
SELECT name, salary, departmentid,
DENSE_RANK() OVER(PARTITION BY departmentid ORDER BY salary DESC) AS drnk
FROM employee
)

SELECT  d.name AS Department, den.name AS Employee, den.salary
FROM drank AS den
LEFT JOIN department AS d
ON den.departmentid = d.id
WHERE drnk <= 3;