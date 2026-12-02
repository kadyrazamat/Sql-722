-- 1. Филиалдар кестесі
CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(20)
);

-- 2. Қызметкерлер кестесі
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    branch_id INT REFERENCES branches(branch_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

-- 3. Оқырмандар кестесі (Дәл 20 оқырманға арналған құрылым)
CREATE TABLE readers (
    reader_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT chk_reader_email CHECK (email LIKE '%@%.%')
);

-- 4. Санаттар кестесі
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

-- 5. Баспалар кестесі
CREATE TABLE publishers (
    publisher_id SERIAL PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- 6. Кітаптар кестесі (Дәл 50 кітап)
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    published_year INT CHECK (published_year BETWEEN 1400 AND 2030),
    category_id INT REFERENCES categories(category_id),
    publisher_id INT REFERENCES publishers(publisher_id)
);

-- 7. Авторлар кестесі
CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

-- 8. Кітап пен авторлар байланысы
CREATE TABLE book_authors (
    book_id INT REFERENCES books(book_id) ON DELETE CASCADE,
    author_id INT REFERENCES authors(author_id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, author_id)
);

-- 9. Кітап даналары
CREATE TABLE book_copies (
    copy_id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(book_id) ON DELETE CASCADE,
    branch_id INT REFERENCES branches(branch_id),
    status VARCHAR(20) DEFAULT 'available' CHECK (status IN ('available', 'borrowed', 'reserved', 'lost'))
);

-- 10. Броньдау кестесі
CREATE TABLE reservations (
    reservation_id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(book_id),
    reader_id INT REFERENCES readers(reader_id),
    reservation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active'
);

-- 11. Кітап беру (Borrowings)
CREATE TABLE borrowings (
    borrowing_id SERIAL PRIMARY KEY,
    copy_id INT REFERENCES book_copies(copy_id),
    reader_id INT REFERENCES readers(reader_id),
    employee_id INT REFERENCES employees(employee_id),
    borrow_date DATE DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) DEFAULT 'borrowed',
    CONSTRAINT chk_borrow_dates CHECK (due_date >= borrow_date)
);

-- 12. Айыппұлдар кестесі
CREATE TABLE fines (
    fine_id SERIAL PRIMARY KEY,
    borrowing_id INT REFERENCES borrowings(borrowing_id),
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    is_paid BOOLEAN DEFAULT FALSE
);

-- 13. Төлемдер кестесі
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    fine_id INT REFERENCES fines(fine_id),
    amount DECIMAL(10, 2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50)
);