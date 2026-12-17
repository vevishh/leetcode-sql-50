-- Write your PostgreSQL query statement below

WITH daily AS(
select visited_on, SUM(amount) as day_amount
from customer
GROUP BY visited_on
ORDER BY visited_on
),
win AS(
SELECT visited_on,
SUM(day_amount) OVER(ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) as amount
FROM daily
)
SELECT visited_on, amount, ROUND(amount/7.0, 2) as average_amount
FROM win
WHERE visited_on >= (SELECT MIN(visited_on) + 6 FROM customer) 
ORDER BY visited_on;