1. Әр санаттағы (category) кітаптардың санын есептеп шығару (GROUP BY)
SELECT c.category_name, COUNT(b.book_id) AS books_count
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_name
ORDER BY books_count DESC;

2. Ең көп сұранысқа ие TOP-5 кітаптарды анықтау (Бизнес-аналитика)
SELECT b.title, COUNT(bw.borrowing_id) AS borrow_count
FROM borrowings bw
JOIN book_copies bc ON bw.copy_id = bc.copy_id
JOIN books b ON bc.book_id = b.book_id
GROUP BY b.title
ORDER BY borrow_count DESC
LIMIT 5;

3. Мерзімі өтіп кеткен, әлі қайтарылмаған кітаптар мен оқырмандардың тізімі
SELECT r.first_name, r.last_name, r.phone, b.title, bw.due_date
FROM borrowings bw
JOIN book_copies bc ON bw.copy_id = bc.copy_id
JOIN books b ON bc.book_id = b.book_id
JOIN readers r ON bw.reader_id = r.reader_id
WHERE bw.return_date IS NULL AND bw.due_date < CURRENT_DATE;

4. Төленген және төленбеген айыппұлдардың жалпы сомасын бөліп көрсету (Conditional Aggregation)
SELECT 
    SUM(CASE WHEN is_paid = TRUE THEN amount ELSE 0 END) AS collected_fines,
    SUM(CASE WHEN is_paid = FALSE THEN amount ELSE 0 END) AS pending_fines,
    SUM(amount) AS total_fines
FROM fines;

5. Әр филиал бойынша кітап даналарының статус түрлерін толық есепке алу (GROUP BY + JOIN)
SELECT br.branch_name, bc.status, COUNT(bc.copy_id) AS status_count
FROM book_copies bc
JOIN branches br ON bc.branch_id = br.branch_id
GROUP BY br.branch_name, bc.status
ORDER BY br.branch_name;

6. Әр баспадан шыққан кітаптардың санын анықтау (GROUP BY)
SELECT p.publisher_name, COUNT(b.book_id) AS total_books
FROM publishers p
LEFT JOIN books b ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_name
ORDER BY total_books DESC;

7. Әр автордың жазған кітап санын есептеу
SELECT a.first_name || ' ' || a.last_name AS author_name, COUNT(ba.book_id) AS books_written
FROM authors a
JOIN book_authors ba ON a.author_id = ba.author_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY books_written DESC;

8. Қай филиалдың кітаптары көбірек берілгенін анықтау (Филиалдар рейтингі)
SELECT br.branch_name, COUNT(bw.borrowing_id) AS total_borrowed_books
FROM borrowings bw
JOIN book_copies bc ON bw.copy_id = bc.copy_id
JOIN branches br ON bc.branch_id = br.branch_id
GROUP BY br.branch_name
ORDER BY total_borrowed_books DESC;

9. Ең көп айыппұл жинаған немесе қарызы бар оқырмандарды анықтау
SELECT r.first_name, r.last_name, SUM(f.amount) AS total_user_fines
FROM fines f
JOIN borrowings bw ON f.borrowing_id = bw.borrowing_id
JOIN readers r ON bw.reader_id = r.reader_id
WHERE f.is_paid = FALSE
GROUP BY r.reader_id, r.first_name, r.last_name
ORDER BY total_user_fines DESC;

10. Айлар бойынша кітап алу статистикасын шығару (Тренмет талдау)
SELECT 
    TO_CHAR(borrow_date, 'YYYY-MM') AS borrow_month,
    COUNT(borrowing_id) AS borrowings_count
FROM borrowings
GROUP BY borrow_month
ORDER BY borrow_month DESC;