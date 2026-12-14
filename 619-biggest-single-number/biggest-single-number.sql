-- Write your PostgreSQL query statement below
WITH cte AS (
SELECT  num, COUNT(num) as count
FROM mynumbers
GROUP BY num
)
SELECT MAX(num) as num
FROM cte
WHERE count = 1;