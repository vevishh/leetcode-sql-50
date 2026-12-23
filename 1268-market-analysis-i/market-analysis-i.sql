
SELECT u.user_id AS buyer_id, u.join_date, COUNT(o.buyer_id) as orders_in_2019
FROM Users as u 
LEFT JOIN orders as o
ON u.user_id = o.buyer_id AND 
EXTRACT(YEAR FROM o.order_date) = 2019
GROUP BY u.user_id, u.join_date;