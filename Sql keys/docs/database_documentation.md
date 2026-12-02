# Database Documentation: Library Management System

## 📊 Дерекқор архитектурасы мен кестелер сипаттамасы
Жоба барлығы өзара байланысқан **13 негізгі кестеден** тұрады. Деректер тұтастығы мен қауіпсіздігі үшін сыртқы кілттер (`FOREIGN KEY`) және 10 шартты тексеру (`CHECK constraints`) қолданылған.

### Негізгі кестелер тізімі:
1. **`branches` (Филиалдар):** Кітапхана бөлімшелерінің мекенжайлары мен байланыс нөмірлері.
2. **`employees` (Қызметкерлер):** Филиал қызметкерлері мен олардың лауазымдары.
3. **`readers` (Оқырмандар):** Жүйеде тіркелген оқырмандардың тізімі (26 нақты оқырман).
4. **`categories` (Санаттар):** Кітаптардың жанрлары (мысалы, Программирование, Тарих, Ғылыми фантастика).
5. **`publishers` (Баспалар):** Кітапты басып шығарған ұйымдар мен елдер.
6. **`books` (Кітаптар):** Жалпы кітап каталогтары (50 нақты кітап атауы, ISBN, шыққан жылы).
7. **`authors` (Авторлар):** Жазушылардың аты-жөні.
8. **`book_authors` (Кітап-Авторлар):** Кітап пен автор арасындағы көп-көпке (`Many-to-Many`) байланыс кестесі.
9. **`book_copies` (Кітап даналары):** Филиалдардағы нақты физикалық кітаптар және олардың статустары (`available`, `borrowed`, `reserved`, `lost`).
10. **`reservations` (Броньдау):** Оқырмандардың кітаптарға жасаған броньдары.
11. **`borrowings` (Кітап беру тарихы):** Кітаптың берілген күні, қайтару мерзімі (`due_date`) және қайтарылған уақыты.
12. **`fines` (Айыппұлдар):** Мерзімі өткен кітаптарға есептелген айыппұл сомалары.
13. **`payments` (Төлемдер):** Есептелген айыппұлдардың төлену тарихы.

## 🔗 Негізгі байланыстар (Relations / Foreign Keys):
* `employees.branch_id` ➔ `branches.branch_id`
* `books.category_id` ➔ `categories.category_id`
* `books.publisher_id` ➔ `publishers.publisher_id`
* `book_copies.book_id` ➔ `books.book_id`
* `book_copies.branch_id` ➔ `branches.branch_id`
* `borrowings.copy_id` ➔ `book_copies.copy_id`
* `borrowings.reader_id` ➔ `readers.reader_id`
* `fines.borrowing_id` ➔ `borrowings.borrowing_id`
* `payments.fine_id` ➔ `fines.fine_id`