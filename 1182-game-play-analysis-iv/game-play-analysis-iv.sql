-- Write your PostgreSQL query statement below
WITH first_login AS (
SELECT player_id, MIN(event_date) AS first_date
FROM Activity
GROUP BY player_id
)
SELECT ROUND(COUNT(p.player_id)::NUMERIC / COUNT(*) ,2) as fraction
FROM first_login AS fi
LEFT JOIN activity as p 
ON p.player_id = fi.player_id
AND p.event_date = fi.first_date + 1;