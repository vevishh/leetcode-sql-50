-- Write your PostgreSQL query statement below
SELECT p.product_name,SUM(o.unit) as unit
FROM products as p
JOIN orders as o
ON p.product_id = o.product_id
-- WHERE o.order_date >= '2020-02-01' 
-- AND  o.order_date < '2020-03-01'
WHERE TO_CHAR(o.order_date, 'YYYY-MM') = '2020-02'
GROUP BY p.product_name
HAVING SUM(o.unit) >= 100;