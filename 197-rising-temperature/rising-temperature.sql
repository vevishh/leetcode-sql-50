-- Write your PostgreSQL query statement below
WITH tem AS (
SELECT 
id,
recordDate,
temperature,
LAG(recordDate) OVER (ORDER BY recordDate) AS prev_date,
LAG(temperature) OVER (ORDER BY recordDate) AS previous_we
FROM weather
)
SELECT id
FROM tem
WHERE temperature > previous_we AND recordDate - prev_date = 1;