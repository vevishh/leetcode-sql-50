-- Write your PostgreSQL query statement below

WITH prev AS
(
SELECT id,temperature,recordDate,
LAG(temperature) OVER(ORDER BY recordDate) as prev_tem,
LAG(recordDate) OVER(ORDER BY recordDate) as prev_date
FROM weather
)
SELECT id
FROM prev
WHERE temperature > prev_tem AND recordDate-prev_date = 1;