-- Write your PostgreSQL query statement below
SELECT  st.student_id, st.student_name, sub.subject_name , COUNT(e.subject_name) as attended_exams
FROM students as st
CROSS JOIN subjects as sub
LEFT JOIN examinations as e
ON e.student_id = st.student_id
AND e.subject_name = sub.subject_name
GROUP BY  st.student_id, st.student_name, sub.subject_name
ORDER BY st.student_id, sub.subject_name
