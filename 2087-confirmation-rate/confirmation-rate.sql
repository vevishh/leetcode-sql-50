-- Write your PostgreSQL query statement below
select s.user_id,
ROUND(COALESCE(SUM(CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END)::NUMERIC / NULLIF(COUNT(c.action),0),0),2) as confirmation_rate
from signups as s
left join confirmations as c
ON c.user_id = s.user_id
GROUP BY s.user_id;