-- Write your PostgreSQL query statement below
-- WITH cte AS(
-- SELECT COUNT(class) as cnt, class
-- FROM courses
-- GROUP BY class
-- )
-- SELECT class
-- FROM cte
-- WHERE cnt > 5;


SELECT class
FROM courses
GROUP BY class
HAVING COUNT(DISTINCT student) >= 5;