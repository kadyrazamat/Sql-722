1. 2015 жылдан кейін шыққан кітаптарды сүзу
SELECT title, published_year FROM books WHERE published_year > 2015;

2. Төленбеген айыппұлдар тізімін шығару
SELECT fine_id, amount FROM fines WHERE is_paid = FALSE;

3. Белгілі бір филиалдағы (мысалы, 1-ші филиал) қолжетімді кітап даналары
SELECT copy_id, book_id, status FROM book_copies WHERE branch_id = 1 AND status = 'available';

4. Белгілі бір санаттағы кітаптарды шығару (мысалы, category_id = 2)
SELECT title, published_year FROM books WHERE category_id = 2;

5. Белгілі бір баспадан шыққан кітаптар
SELECT title FROM books WHERE publisher_id = 1;

6. Төленген айыппұлдарды сүзу
SELECT * FROM fines WHERE is_paid = TRUE;

7. Статусы 'borrowed' болып тұрған кітап даналары
SELECT * FROM book_copies WHERE status = 'borrowed';

8. Белгілі бір филиалдың қызметкерлері
SELECT first_name, last_name, position FROM employees WHERE branch_id = 1;

9. Белгілі бір мерзімнен бұрын берілген немесе активті броньдар
SELECT * FROM reservations WHERE status = 'active';

10. Белгілі бір елде орналасқан баспалар (мысалы, Қазақстан)
SELECT publisher_name FROM publishers WHERE country = 'Қазақстан';

11. Шартқа сәйкес белгілі бір жылдары шыққан кітаптар (аралық)
SELECT title, published_year FROM books WHERE published_year BETWEEN 2015 AND 2022;

12. Есімдері белгілі бір әріптен басталатын оқырмандар
SELECT first_name, last_name FROM readers WHERE first_name LIKE 'А%';

13. Телефон нөмірі бар оқырмандарды ғана шығару
SELECT first_name, last_name, phone FROM readers WHERE phone IS NOT NULL;