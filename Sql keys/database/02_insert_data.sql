-- 1. Филиалдар
INSERT INTO branches (branch_name, address, phone) VALUES
('Орталық қалалық кітапхана', 'Абай даңғылы, 15', '+77011234567'),
('№2 Бөлімше кітапхана', 'Достық көшесі, 42', '+77029876543');

-- 2. Санаттар
INSERT INTO categories (category_name) VALUES
('Ғылыми фантастика'), ('Программирование'), ('Тарих'), ('Классикалық әдебиет'), ('Бизнес және мотивация');

-- 3. Баспалар
INSERT INTO publishers (publisher_name, country) VALUES
('Атамұра', 'Қазақстан'),
('O`Reilly Media', 'АҚШ'),
('Мектеп', 'Қазақстан'),
('EXMO', 'Ресей');

-- 4. Авторлар
INSERT INTO authors (first_name, last_name) VALUES
('Мұхтар', 'Әуезов'),
('Бьярне', 'Страуструп'),
('Айн', 'Рэнд'),
('Абай', 'Құнанбайұлы'),
('Марк', 'Твен');

-- 5. 50 Кітапты енгізу
INSERT INTO books (title, isbn, published_year, category_id, publisher_id)
SELECT 
    'Кітап атауы №' || i AS title,
    '978-601-' || LPAD(i::text, 4, '0') || '-' || (i % 10) AS isbn,
    2000 + (i % 25) AS published_year,
    (i % 5) + 1 AS category_id,
    (i % 4) + 1 AS publisher_id
FROM generate_series(1, 50) AS s(i);

-- 6. Авторлар мен кітаптарды байланыстыру
INSERT INTO book_authors (book_id, author_id)
SELECT 
    b.book_id,
    ((b.book_id - 1) % 5) + 1 AS author_id
FROM books b;

-- 7. Қызметкерлер
INSERT INTO employees (first_name, last_name, position, branch_id) VALUES
('Анар', 'Серікова', 'Кітапханашы', 1),
('Ержан', 'Қалиев', 'Бас менеджер', 2);

-- 8. СУРЕТТЕГІ 26 АДАМ (Тек аты және тегі)
INSERT INTO readers (first_name, last_name, email, phone) VALUES
('Алмасбек', 'Мағзұм', 'almasbek.m@mail.com', '+77051000001'),
('Іңкәр', 'Алмасқызы', 'inkar.a@mail.com', '+77051000002'),
('Батырхан', 'Арманұлы', 'batyrhan.a@mail.com', '+77051000003'),
('Ерғұлан', 'Арынбай', 'erbulan.a@mail.com', '+77051000004'),
('Мейіржан', 'Арыстанбек', 'meirjan.a@mail.com', '+77051000005'),
('Ерасыл', 'Әуелбек', 'yerasyl.a@mail.com', '+77051000006'),
('Бибарис', 'Багдатов', 'bibaris.b@mail.com', '+77051000007'),
('Болат', 'Бакытжан', 'bolat.b@mail.com', '+77051000008'),
('Диас', 'Дарментаев', 'dias.d@mail.com', '+77051000009'),
('Рустем', 'Демеев', 'rustem.d@mail.com', '+77051000010'),
('Айтмұхаммед', 'Доғдырбай', 'aitmuhammed.d@mail.com', '+77051000011'),
('Нұрдәулет', 'Ерсайын', 'nurdaulet.e@mail.com', '+77051000012'),
('Жансая', 'Ерубаева', 'zhansaya.e@mail.com', '+77051000013'),
('Елдос', 'Жұмабек', 'eldos.zh@mail.com', '+77051000014'),
('Балжан', 'Иманалиева', 'balzhan.i@mail.com', '+77051000015'),
('Азамат', 'Кадыр', 'kadyr.azamat@mail.com', '+77051000016'),
('Ынтымақ', 'Күмісбек', 'intymak.k@mail.com', '+77051000017'),
('Расул', 'Қалибекұлы', 'rasul.k@mail.com', '+77051000018'),
('Еркебулан', 'Койшыбек', 'erkebulan.k@mail.com', '+77051000019'),
('Нұрасыл', 'Мәлихан', 'nurasyl.m@mail.com', '+77051000020'),
('Адель', 'Рахимжан', 'adel.r@mail.com', '+77051000021'),
('Думан', 'Рысқұл', 'duman.r@mail.com', '+77051000022'),
('Аяулым', 'Серік', 'ayaulym.s@mail.com', '+77051000023'),
('Архат', 'Тлеубай', 'arkhat.t@mail.com', '+77051000024'),
('Мырзабек', 'Тұрсынбек', 'myrzabek.t@mail.com', '+77051000025'),
('Бахыт', 'Шевкет', 'bakhyt.sh@mail.com', '+77051000026');

-- 9. Кітап даналары
INSERT INTO book_copies (book_id, branch_id, status)
SELECT 
    b.book_id,
    (b.book_id % 2) + 1 AS branch_id,
    CASE WHEN b.book_id % 4 = 0 THEN 'borrowed' ELSE 'available' END AS status
FROM books b;

-- 10. Берілген кітаптар мен айыппұлдарды генерациялау
INSERT INTO borrowings (copy_id, reader_id, employee_id, borrow_date, due_date, status)
SELECT 
    bc.copy_id,
    ((bc.copy_id - 1) % 26) + 1 AS reader_id,
    1 AS employee_id,
    CURRENT_DATE - INTERVAL '10 day' AS borrow_date,
    CURRENT_DATE - INTERVAL '2 day' AS due_date,
    'overdue'
FROM book_copies bc
WHERE bc.status = 'borrowed';

INSERT INTO fines (borrowing_id, amount, is_paid)
SELECT 
    borrowing_id,
    1000.00 AS amount,
    FALSE AS is_paid
FROM borrowings;
