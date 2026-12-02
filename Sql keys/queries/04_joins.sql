1. Кітаптарды, авторлары мен баспаларын бір кестеге толық біріктіріп шығару
SELECT b.title, a.first_name || ' ' || a.last_name AS author_name, p.publisher_name, c.category_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
JOIN publishers p ON b.publisher_id = p.publisher_id
JOIN categories c ON b.category_id = c.category_id;

2. Қай оқырман қандай кітапты алғанын, қай филиалдан және қандай қызметкер бергенін анықтау
SELECT r.first_name, r.last_name, b.title, br.branch_name, e.first_name AS employee_name, bw.borrow_date, bw.due_date
FROM borrowings bw
JOIN book_copies bc ON bw.copy_id = bc.copy_id
JOIN books b ON bc.book_id = b.book_id
JOIN branches br ON bc.branch_id = br.branch_id
JOIN readers r ON bw.reader_id = r.reader_id
JOIN employees e ON bw.employee_id = e.employee_id;

3. Оқырмандар мен олардың айыппұлдары арасындағы байланысты шығару
SELECT r.first_name, r.last_name, f.amount, f.is_paid
FROM fines f
JOIN borrowings bw ON f.borrowing_id = bw.borrowing_id
JOIN readers r ON bw.reader_id = r.reader_id;

4. Қызметкерлер мен олардың жұмыс істейтін филиалдарының мекенжайы
SELECT e.first_name, e.last_name, e.position, br.branch_name, br.address
FROM employees e
JOIN branches br ON e.branch_id = br.branch_id;

5. Броньдалған кітаптар мен оқырман деректерін біріктіру
SELECT r.first_name, r.last_name, b.title, res.reservation_date, res.status
FROM reservations res
JOIN books b ON res.book_id = b.book_id
JOIN readers r ON res.reader_id = r.reader_id;

6. Төлемдер мен тиісті айыппұлдарды байланыстырып шығару
SELECT p.payment_id, p.amount, p.payment_method, f.amount AS fine_amount, p.payment_date
FROM payments p
JOIN fines f ON p.fine_id = f.fine_id;

7. Физикалық кітап даналарының қай филиалға тиесілі екенін және кітап атауын көру
SELECT bc.copy_id, b.title, br.branch_name, bc.status
FROM book_copies bc
JOIN books b ON bc.book_id = b.book_id
JOIN branches br ON bc.branch_id = br.branch_id;

8. Белгілі бір автордың жазған кітаптары мен баспаларын шығару
SELECT a.first_name || ' ' || a.last_name AS author_name, b.title, p.publisher_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
JOIN publishers p ON b.publisher_id = p.publisher_id;

9. Кітап пен оның санатын байланыстырып шығару
SELECT b.title, c.category_name, b.published_year
FROM books b
JOIN categories c ON b.category_id = c.category_id;

10. Берілген кітаптар тарихын толық көру (Кітап, оқырман, қызметкер)
SELECT bw.borrowing_id, r.first_name || ' ' || r.last_name AS reader_name, b.title AS book_title, bw.status
FROM borrowings bw
JOIN book_copies bc ON bw.copy_id = bc.copy_id
JOIN books b ON bc.book_id = b.book_id
JOIN readers r ON bw.reader_id = r.reader_id;