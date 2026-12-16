-- Write your PostgreSQL query statement below
WITH w_limit AS (
SELECT person_name, turn,
SUM(weight) OVER(ORDER BY turn) as total_weight
FROM queue
)
SELECT person_name
FROM w_limit
WHERE total_weight <= 1000
ORDER BY total_weight DESC
LIMIT 1;

