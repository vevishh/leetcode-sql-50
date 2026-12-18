-- Write your PostgreSQL query statement below
WITH den AS (
SELECT salary,
DENSE_RANK() OVER(ORDER BY salary DESC) AS drnk
FROM employee
WHERE salary IS NOT NULL
)
SELECT MAX(salary) AS SecondHighestSalary 
FROM den
WHERE drnk = 2;
