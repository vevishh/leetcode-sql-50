-- Write your PostgreSQL query statement below
WITH number AS (
SELECT id, num,
LEAD(num) OVER(ORDER BY id) AS next_num,
LEAD(num, 2) OVER(ORDER BY id) AS next_next_num
FROM logs
)
SELECT DISTINCT num AS ConsecutiveNums 
FROM number
WHERE num = next_num AND num = next_next_num