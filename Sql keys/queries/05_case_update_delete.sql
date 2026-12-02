1. Оқырманның телефон нөмірін жаңарту (UPDATE)
UPDATE readers 
SET phone = '+77059998877' 
WHERE reader_id = 1;

2. Кітап данасының статусын 'borrowed' деп өзгерту (UPDATE)
UPDATE book_copies 
SET status = 'borrowed' 
WHERE copy_id = 3;

3. Айыппұлдың төленген статусын өзгерту (UPDATE)
UPDATE fines 
SET is_paid = TRUE 
WHERE fine_id = 1;

4. Қызметкердің лауазымын жаңарту (UPDATE)
UPDATE employees 
SET position = 'Аға кітапханашы' 
WHERE employee_id = 1;

5. Белгілі бір көне жарамсыз броньды жою (DELETE)
DELETE FROM reservations 
WHERE status = 'cancelled' AND reservation_id = 999; -- Шартты мысал

6. Шартты оператор (CASE) арқылы айыппұлдарды көлеміне қарай санаттау
SELECT 
    f.fine_id,
    f.amount,
    CASE 
        WHEN f.amount > 1500 THEN 'Үлкен айыппұл'
        WHEN f.amount BETWEEN 800 AND 1500 THEN 'Орташа айыппұл'
        ELSE 'Кіші айыппұл'
    END AS fine_category
FROM fines f;

7. Кітаптардың шыққан жылына қарай дәуірін анықтау (CASE)
SELECT 
    title,
    published_year,
    CASE 
        WHEN published_year >= 2020 THEN 'Жаңа басылым'
        WHEN published_year BETWEEN 2010 AND 2019 THEN 'Заманауи басылым'
        ELSE 'Классикалық/Ескі басылым'
    END AS book_era
FROM books;

8. Кітап данасының статусына қарай мәтіндік түсінік беру (CASE)
SELECT 
    copy_id,
    status,
    CASE 
        WHEN status = 'available' THEN 'Қолжетімді, алуға болады'
        WHEN status = 'borrowed' THEN 'Қолдаушыда / Берілген'
        WHEN status = 'reserved' THEN 'Броньға қойылған'
        ELSE 'Жоғалған немесе белгісіз'
    END AS status_description
FROM book_copies;

9. Оқырмандардың поштасына қарай доменін бағалау (CASE)
SELECT 
    first_name,
    email,
    CASE 
        WHEN email LIKE '%@mail.com' THEN 'Mail поштасы'
        ELSE 'Басқа домен'
    END AS email_type
FROM readers;

10. Айыппұлдың төленген-төленбегенін толық мәтінмен көрсету (CASE)
SELECT 
    fine_id,
    amount,
    CASE 
        WHEN is_paid = TRUE THEN 'Төленген'
        ELSE 'Төленмеген (Қарыз)'
    END AS payment_status_text
FROM fines;