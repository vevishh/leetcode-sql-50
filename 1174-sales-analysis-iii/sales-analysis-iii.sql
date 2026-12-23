-- Write your PostgreSQL query statement below
SELECT  p.product_id, p.product_name
FROM product as p
JOIN sales as s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING MIN(sale_date) >= DATE '2019-01-01' AND 
MAX(sale_date) <= DATE '2019-03-31';