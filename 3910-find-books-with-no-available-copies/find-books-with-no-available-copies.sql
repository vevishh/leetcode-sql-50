-- -- Write your PostgreSQL query statement below

-- WITH cte AS(
-- SELECT lb.book_id, br.return_date,lb.title,lb.author,lb.genre,lb.publication_year,lb.total_copies, COUNT(*) as cb
-- FROM library_books as lb
-- LEFT JOIN borrowing_records as br
-- ON lb.book_id = br.book_id 
-- WHERE  br.return_date  IS NULL
-- GROUP BY lb.book_id, br.return_date,lb.title,lb.author,lb.genre,lb.publication_year,lb.total_copies

-- )
-- SELECT book_id, title,author, genre, publication_year,
-- CASE 
-- WHEN total_copies - cb = 0 THEN total_copies END AS current_borrowers
-- FROM cte

SELECT lb.book_id,lb.title,lb.author,lb.genre,lb.publication_year, COUNT(br.book_id) as current_borrowers
FROM library_books as lb
LEFT JOIN borrowing_records as br
ON lb.book_id = br.book_id 
AND br.return_date  IS NULL
GROUP BY lb.book_id, br.return_date,lb.title,lb.author,lb.genre,lb.publication_year,lb.total_copies
HAVING COUNT(br.book_id) - total_copies = 0
ORDER BY current_borrowers DESC, lb.title;