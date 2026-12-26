-- Write your PostgreSQL query statement below
SELECT user_id, email
FROM users
WHERE email ~ '^[A-Za-z0-9_]+@[A-za-z]+\.com$'
ORDER BY user_id;