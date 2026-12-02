1. Оқырмандардың email форматын тексеру
ALTER TABLE readers
ADD CONSTRAINT chk_reader_email_format 
CHECK (email LIKE '%@%.%');

2. Оқырмандардың телефон нөмірінің ұзындығын тексеру
ALTER TABLE readers
ADD CONSTRAINT chk_reader_phone_len 
CHECK (LENGTH(phone) >= 10);

3. Кітаптың шыққан жылын шектеу (1400 және 2026 жылдар аралығы)
ALTER TABLE books
ADD CONSTRAINT chk_book_published_year 
CHECK (published_year BETWEEN 1400 AND 2026);

4. Кітап даналарының статусын тексеру ('available', 'borrowed', 'reserved', 'lost')
ALTER TABLE book_copies
ADD CONSTRAINT chk_copy_status_values 
CHECK (status IN ('available', 'borrowed', 'reserved', 'lost'));

5. Кітапты қайтару мерзімі алу күнінен кейін немесе тең болуын тексеру
ALTER TABLE borrowings
ADD CONSTRAINT chk_borrowing_dates_valid 
CHECK (due_date >= borrow_date);

6. Берілген кітаптың статусын тексеру ('borrowed', 'returned', 'overdue')
ALTER TABLE borrowings
ADD CONSTRAINT chk_borrowing_status_values 
CHECK (status IN ('borrowed', 'returned', 'overdue'));

7. Айыппұл сомасы 0-ден үлкен болуын тексеру
ALTER TABLE fines
ADD CONSTRAINT chk_fine_amount_positive 
CHECK (amount > 0);

8. Төлем сомасы 0-ден үлкен болуын тексеру
ALTER TABLE payments
ADD CONSTRAINT chk_payment_amount_positive 
CHECK (amount > 0);

9. Броньдау (reservations) статусын тексеру ('active', 'fulfilled', 'cancelled')
ALTER TABLE reservations
ADD CONSTRAINT chk_reservation_status_values 
CHECK (status IN ('active', 'fulfilled', 'cancelled'));

10. Қызметкерлердің қабылдану күні болашақ уақыт болмауын тексеру
ALTER TABLE employees
ADD CONSTRAINT chk_employee_hire_date 
CHECK (hire_date <= CURRENT_DATE);