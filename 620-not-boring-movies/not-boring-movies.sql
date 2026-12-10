-- Write your PostgreSQL query statement below
select id, movie, description, rating
from cinema
where id % 2 = 1 
AND description <> 'boring'
ORDER BY rating DESC; 