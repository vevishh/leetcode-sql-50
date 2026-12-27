-- Write your PostgreSQL query statement below

WITH seasonal AS (
SELECT category, quantity,
CASE 
WHEN EXTRACT(MONTH FROM sale_date) IN (12,1,2) THEN 'Winter'
WHEN EXTRACT(MONTH FROM sale_date) IN (3,4,5) THEN 'Spring'
WHEN EXTRACT(MONTH FROM sale_date) IN (6,7,8) THEN 'Summer'
ELSE 'Fall' END AS  season,  quantity * price  as revenue
FROM sales as s
LEFT JOIN products as p
ON s.product_id = p.product_id
),
total as (
SELECT category , season, SUM(quantity) as total_quantity, SUM(revenue) AS total_revenue 
FROM seasonal
GROUP BY category, season
),
rnk as (
SELECT season, category, total_quantity, total_revenue,
DENSE_RANK() OVER(PARTITION BY season ORDER BY total_quantity DESC, total_revenue DESC, category ASC) as dnk
FROM total
)
SELECT season, category, total_quantity, total_revenue
FROM rnk
WHERE dnk = 1
