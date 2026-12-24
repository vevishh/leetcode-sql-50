-- Write your PostgreSQL query statement below
WITH con AS     
(SELECT id,visit_date,people,
id - ROW_NUMBER() OVER(ORDER BY id) AS streak
FROM stadium
WHERE people >=100
),
count AS (
    SELECT id,visit_date,people, streak,
    COUNT(*) OVER(PARTITION BY streak) AS day
    FROM con
)
SELECT id,visit_date,people
FROM count
WHERE day >= 3
ORDER BY visit_date





