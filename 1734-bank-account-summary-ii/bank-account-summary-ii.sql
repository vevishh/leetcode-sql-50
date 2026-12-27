-- Write your PostgreSQL query statement below
SELECT u.name AS "NAME", SUM(t.amount) as "BALANCE"
FROM users as u
JOIN transactions as t
ON u.account = t.account
GROUP BY u.name
HAVING SUM(t.amount) > 10000;