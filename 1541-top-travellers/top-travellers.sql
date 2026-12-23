-- Write your PostgreSQL query statement below
SELECT u.name, COALESCE(SUM(i.distance),0) as travelled_distance
FROM Users as u
LEFT JOIN rides as i
ON u.id = i.user_id
GROUP BY u.name, u.id
ORDER BY travelled_distance DESC, u.name ;