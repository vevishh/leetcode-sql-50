-- Write your PostgreSQL query statement below
SELECT MAX(num)  as num
FROM  (SELECT num
FROM mynumbers
GROUP BY num
HAVING count(num) = 1
ORDER BY num DESC
LIMIT 1
) as sub