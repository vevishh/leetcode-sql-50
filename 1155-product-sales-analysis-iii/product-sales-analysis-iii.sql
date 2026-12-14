-- Write your PostgreSQL query statement below
WITH first_sales AS (
SELECT product_id, MIN(year) AS first_year
FROM sales
GROUP BY product_id
)
SELECT s.product_id, f.first_year, s.quantity, s.price
FROM sales AS s
JOIN first_sales AS f 
ON s.product_id = f.product_id
AND s.year = f.first_year
