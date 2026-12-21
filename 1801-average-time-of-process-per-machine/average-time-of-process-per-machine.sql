-- Write your PostgreSQL query statement below
SELECT s.machine_id,
ROUND(AVG(e.timestamp - s.timestamp)::numeric,3) as processing_time
FROM  activity as s
JOIN activity as e
ON s.machine_id = e.machine_id
AND s.process_id = e.process_id
WHERE s.activity_type = 'start'
AND e.activity_type  ='end'
GROUP BY s.machine_id

