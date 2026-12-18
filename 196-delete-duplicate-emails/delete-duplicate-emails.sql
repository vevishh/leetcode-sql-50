-- Write your PostgreSQL query statement below
DELETE FROM person as p1
USING person as p2
WHERE p1.email = p2.email
AND p1.id > p2.id;