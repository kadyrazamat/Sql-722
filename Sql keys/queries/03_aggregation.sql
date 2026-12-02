1. Айыппұлдардан түскен немесе түсуі тиіс жалпы сома
SELECT SUM(amount) AS total_fines_amount FROM fines;

2. Төленген айыппұлдардың жалпы сомасы
SELECT SUM(amount) AS paid_fines_total FROM fines WHERE is_paid = TRUE;

3. Төленбеген айыппұлдардың жалпы сомасы
SELECT SUM(amount) AS unpaid_fines_total FROM fines WHERE is_paid = FALSE;

4. Ең ерте шыққан кітаптың жылын табу
SELECT MIN(published_year) AS oldest_book_year FROM books;

5. Ең соңғы шыққан кітаптың жылын табу
SELECT MAX(published_year) AS newest_book_year FROM books;

6. Кітаптардың орташа шыққан жылын есептеу
SELECT AVG(published_year) AS average_publication_year FROM books;

7. Базадағы қызметкерлердің жалпы саны
SELECT COUNT(*) AS total_employees FROM employees;

8. Базадағы баспалардың жалпы саны
SELECT COUNT(*) AS total_publishers FROM publishers;

9. Базадағы авторлардың жалпы саны
SELECT COUNT(*) AS total_authors FROM authors;

10. Төлемдер кестесіндегі транзакциялардың жалпы саны
SELECT COUNT(*) AS total_payments FROM payments;

11. Төлемдер арқылы түскен жалпы қаржы сомасы
SELECT SUM(amount) AS total_payments_sum FROM payments;

12. Ең үлкен айыппұл сомасын анықтау
SELECT MAX(amount) AS max_fine FROM fines;

13. Ең кіші айыппұл сомасын анықтау
SELECT MIN(amount) AS min_fine FROM fines;