1. Барлық оқырмандардың тізімін көру
SELECT * FROM readers;

2. Барлық кітаптардың аттары мен шыққан жылдарын шығару
SELECT title, published_year FROM books;

3. Кітапхана филиалдарының атаулары мен мекенжайлары
SELECT branch_name, address FROM branches;

4. Қызметкерлердің аты-жөні мен лауазымдары
SELECT first_name, last_name, position FROM employees;

5. Барлық санаттардың (categories) тізімі
SELECT * FROM categories;

6. Барлық баспалардың тізімі мен елдері
SELECT publisher_name, country FROM publishers;

7. Кітапханадағы барлық кітаптардың жалпы саны
SELECT COUNT(*) AS total_books FROM books;

8. Базадағы оқырмандардың жалпы саны
SELECT COUNT(*) AS total_readers FROM readers;

9. Физикалық кітап даналарының жалпы саны
SELECT COUNT(*) AS total_copies FROM book_copies;

10. Барлық авторлардың тізімі
SELECT * FROM authors;

11. Барлық броньдаулардың тізімі
SELECT * FROM reservations;

12. Барлық айыппұлдардың тізімі
SELECT * FROM fines;

13. Барлық төлемдердің тізімі
SELECT * FROM payments;