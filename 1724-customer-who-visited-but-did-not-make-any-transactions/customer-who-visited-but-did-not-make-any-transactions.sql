-- Write your PostgreSQL query statement below
SELECT v.customer_id, COUNT(*) as count_no_trans 
FROM visits as v
LEFT JOIN transactions as t
ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id
ORDER BY count_no_trans;