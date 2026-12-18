-- Write your PostgreSQL query statement below
WITH all_people AS 
(
SELECT requester_id AS id
FROM requestaccepted
UNION ALL
SELECT accepter_id AS id
FROM requestaccepted
)

SELECT id, COUNT(*) as num
FROM all_people
GROUP BY id
ORDER BY num DESC
LIMIT 1;
