-- Write your PostgreSQL query statement below
(
SELECT u.name as results
FROM movierating as mr
JOIN users as u
ON u.user_id = mr.user_id
GROUP BY u.name, u.user_id
ORDER BY COUNT(*) DESC,u.name ASC
LIMIT 1
)
UNION ALL
(
SELECT  m.title as results
FROM movierating as mr
JOIN movies as m
ON m.movie_id = mr.movie_id
WHERE mr.created_at >= DATE '2020-02-01' 
AND mr.created_at < DATE '2020-03-01'
GROUP BY m.title
ORDER BY AVG(mr.rating) DESC, m.title ASC
LIMIT 1
);