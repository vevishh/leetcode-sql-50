-- Write your PostgreSQL query statement below
SELECT TO_CHAR(trans_date, 'YYYY-MM') AS month, country,
COUNT(*) AS trans_count,
-- COUNT(*) FILTER (WHERE state = 'approved') as approved_count
COUNT(CASE WHEN state = 'approved' THEN 1 END) as approved_count,
SUM(amount) AS trans_total_amount,
SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM transactions
GROUP BY TO_CHAR(trans_date, 'YYYY-MM'), country;