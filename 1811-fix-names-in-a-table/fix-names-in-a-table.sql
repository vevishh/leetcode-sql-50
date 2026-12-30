-- Write your PostgreSQL query statement below
SELECT user_id, UPPER(LEFT(name,1)) || LOWER(SUBSTRING(name,2)) as name
FROM users
ORDER BY user_id;