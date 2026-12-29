-- Write your PostgreSQL query statement below


SELECT a.machine_id, ROUND(AVG(a.timestamp - ac.timestamp)::numeric,3) AS processing_time
FROM activity as a
JOIN activity as ac
ON a.machine_id = ac.machine_id AND
a.process_id = ac.process_id
WHERE a.activity_type = 'end' AND ac.activity_type = 'start'
GROUP BY a.machine_id

