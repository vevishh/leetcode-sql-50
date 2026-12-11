# Write your MySQL query statement below
select contest_id, 
ROUND(COUNT(user_id) / (SELECT COUNT(*) FROM users) * 100, 2) as percentage
from register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id;
