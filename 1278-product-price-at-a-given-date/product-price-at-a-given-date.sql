-- Write your PostgreSQL query statement below
WITH ranked AS (
SELECT product_id,new_price, change_date,
ROW_NUMBER() OVER(PARTITION BY product_id ORDER BY change_date DESC) AS rn
FROM products
WHERE change_date <= '2019-08-16'
)
SELECT p.product_id, COALESCE(l.new_price,10) AS price
FROM (SELECT DISTINCT product_id FROM products) AS p
LEFT JOIN ranked as l
ON l.product_id = p.product_id
AND l.rn = 1;