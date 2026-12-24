-- Write your PostgreSQL query statement below
select s.name
from salesperson as s
where s.sales_id NOT IN (
    SELECT o.sales_id
    FROM orders as o
    JOIN company as c
    ON o.com_id = c.com_id
    WHERE c.name = 'RED'
);

