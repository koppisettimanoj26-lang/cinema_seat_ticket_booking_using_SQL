CREATE DATABASE IF NOT EXISTS movie_ticket_management;
USE movie_ticket_management;

-- ============================================================
-- TABLES
-- ============================================================

-- 1. MOVIES
CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duration_minutes INT NOT NULL,
    language VARCHAR(40) NOT NULL,
    release_date DATE
);

-- 2. SCREENS
CREATE TABLE screens (
    screen_id INT PRIMARY KEY,
    screen_name VARCHAR(30) NOT NULL,
    theater_name VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL,
    location VARCHAR(100) NOT NULL
);

-- 3. CUSTOMERS
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    created_at DATETIME NOT NULL
);

-- 4. SHOWS
CREATE TABLE shows (
    show_id INT PRIMARY KEY,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,

    CONSTRAINT fk_shows_movie
        FOREIGN KEY (movie_id) REFERENCES movies(movie_id),

    CONSTRAINT fk_shows_screen
        FOREIGN KEY (screen_id) REFERENCES screens(screen_id),

    CONSTRAINT uq_screen_show
        UNIQUE (screen_id, show_date, show_time),

    CONSTRAINT uq_show_screen
        UNIQUE (show_id, screen_id)
);

-- 5. SEATS
CREATE TABLE seats (
    seat_id INT PRIMARY KEY,
    screen_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    seat_type ENUM('Regular', 'Premium', 'Recliner') NOT NULL,
    price DECIMAL(8,2) NOT NULL,

    CONSTRAINT fk_seats_screen
        FOREIGN KEY (screen_id) REFERENCES screens(screen_id),

    CONSTRAINT uq_screen_seat
        UNIQUE (screen_id, seat_number),

    CONSTRAINT uq_seat_screen
        UNIQUE (seat_id, screen_id)
);

-- 6. BOOKINGS
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    show_id INT NOT NULL,
    booking_date DATETIME NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    status ENUM('Confirmed', 'Pending', 'Cancelled')
        NOT NULL DEFAULT 'Confirmed',

    CONSTRAINT fk_bookings_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),

    CONSTRAINT fk_bookings_show
        FOREIGN KEY (show_id) REFERENCES shows(show_id),

    CONSTRAINT uq_booking_show
        UNIQUE (booking_id, show_id)
);

-- 7. BOOKING_SEATS
CREATE TABLE booking_seats (
    booking_seat_id INT PRIMARY KEY,
    booking_id INT NOT NULL,
    show_id INT NOT NULL,
    screen_id INT NOT NULL,
    seat_id INT NOT NULL,
    price_at_booking DECIMAL(8,2) NOT NULL,

    CONSTRAINT fk_booking_seats_booking_show
        FOREIGN KEY (booking_id, show_id)
        REFERENCES bookings(booking_id, show_id),

    CONSTRAINT fk_booking_seats_show_screen
        FOREIGN KEY (show_id, screen_id)
        REFERENCES shows(show_id, screen_id),

    CONSTRAINT fk_booking_seats_seat_screen
        FOREIGN KEY (seat_id, screen_id)
        REFERENCES seats(seat_id, screen_id),

    CONSTRAINT uq_show_seat
        UNIQUE (show_id, seat_id)
);

-- ============================================================
-- 3. SAMPLE DATA
-- ============================================================

-- MOVIES: 4
INSERT INTO movies
(movie_id, title, genre, duration_minutes, language, release_date)
VALUES
(1, 'Sahasam', 'Teasure_hunt', 142, 'Telugu', '2014-02-14'),
(2, 'Pushpa_2', 'Drama', 184, 'Telugu', '2024-12-06'),
(3, 'Mahendragiri_varahi', 'Action Thriller', 136, 'Telugu', '2026-09-15'),
(4, 'Romanchakam', 'Romance', 130, 'Telugu', '2026-09-15');

-- SCREENS: 4
INSERT INTO screens
(screen_id, screen_name, theater_name, total_seats, location)
VALUES
(1, 'Screen 1', 'Sangam', 12, 'Visakhapatnam'),
(2, 'Screen 2', 'Sarat', 12, 'Visakhapatnam'),
(3, 'Screen 3', 'Kinera', 12, 'Visakhapatnam'),
(4, 'Screen 4', 'Kamesheswari', 12, 'Visakhapatnam');

-- SEATS: 48
-- Each screen: 4 Regular, 4 Premium, 4 Recliner
INSERT INTO seats
(seat_id, screen_id, seat_number, seat_type, price)
VALUES
(1,1,'A1','Regular',150.00),
(2,1,'A2','Regular',150.00),
(3,1,'A3','Regular',150.00),
(4,1,'A4','Regular',150.00),
(5,1,'B1','Premium',220.00),
(6,1,'B2','Premium',220.00),
(7,1,'B3','Premium',220.00),
(8,1,'B4','Premium',220.00),
(9,1,'C1','Recliner',300.00),
(10,1,'C2','Recliner',300.00),
(11,1,'C3','Recliner',300.00),
(12,1,'C4','Recliner',300.00),

(13,2,'A1','Regular',150.00),
(14,2,'A2','Regular',150.00),
(15,2,'A3','Regular',150.00),
(16,2,'A4','Regular',150.00),
(17,2,'B1','Premium',220.00),
(18,2,'B2','Premium',220.00),
(19,2,'B3','Premium',220.00),
(20,2,'B4','Premium',220.00),
(21,2,'C1','Recliner',300.00),
(22,2,'C2','Recliner',300.00),
(23,2,'C3','Recliner',300.00),
(24,2,'C4','Recliner',300.00),

(25,3,'A1','Regular',150.00),
(26,3,'A2','Regular',150.00),
(27,3,'A3','Regular',150.00),
(28,3,'A4','Regular',150.00),
(29,3,'B1','Premium',220.00),
(30,3,'B2','Premium',220.00),
(31,3,'B3','Premium',220.00),
(32,3,'B4','Premium',220.00),
(33,3,'C1','Recliner',300.00),
(34,3,'C2','Recliner',300.00),
(35,3,'C3','Recliner',300.00),
(36,3,'C4','Recliner',300.00),

(37,4,'A1','Regular',150.00),
(38,4,'A2','Regular',150.00),
(39,4,'A3','Regular',150.00),
(40,4,'A4','Regular',150.00),
(41,4,'B1','Premium',220.00),
(42,4,'B2','Premium',220.00),
(43,4,'B3','Premium',220.00),
(44,4,'B4','Premium',220.00),
(45,4,'C1','Recliner',300.00),
(46,4,'C2','Recliner',300.00),
(47,4,'C3','Recliner',300.00),
(48,4,'C4','Recliner',300.00);

-- SHOWS: 16
INSERT INTO shows
(show_id, movie_id, screen_id, show_date, show_time)
VALUES
(1,1,1,'2026-10-12','10:00:00'),
(2,2,1,'2026-10-12','13:30:00'),
(3,3,1,'2026-10-12','17:00:00'),
(4,4,1,'2026-10-12','20:30:00'),
(5,2,2,'2026-10-12','10:00:00'),
(6,3,2,'2026-10-12','13:30:00'),
(7,4,2,'2026-10-12','17:00:00'),
(8,1,2,'2026-10-12','20:30:00'),
(9,3,3,'2026-10-12','10:00:00'),
(10,4,3,'2026-10-12','13:30:00'),
(11,1,3,'2026-10-12','17:00:00'),
(12,2,3,'2026-10-12','20:30:00'),
(13,4,4,'2026-10-12','10:00:00'),
(14,1,4,'2026-10-12','13:30:00'),
(15,2,4,'2026-10-12','17:00:00'),
(16,3,4,'2026-10-12','20:30:00');

-- CUSTOMERS: 8
INSERT INTO customers
(customer_id, customer_name, email, phone, created_at)
VALUES
(1,'Rahul Kumar','rahul.kumar@example.com','9876501001','2026-09-01 10:15:00'),
(2,'Priya Sharma','priya.sharma@example.com','9876501002','2026-09-02 11:20:00'),
(3,'Arjun Reddy','arjun.reddy@example.com','9876501003','2026-09-03 12:30:00'),
(4,'Sneha Rao','sneha.rao@example.com','9876501004','2026-09-04 09:45:00'),
(5,'Kiran Patel','kiran.patel@example.com','9876501005','2026-09-05 14:00:00'),
(6,'Ananya Das','ananya.das@example.com','9876501006','2026-09-06 16:10:00'),
(7,'Vikram Singh','vikram.singh@example.com','9876501007','2026-09-07 17:25:00'),
(8,'Meera Nair','meera.nair@example.com','9876501008','2026-09-08 13:35:00');

-- BOOKINGS: 8
INSERT INTO bookings
(booking_id, customer_id, show_id, booking_date, total_amount, status)
VALUES
(101,1,1,'2026-10-10 09:15:00',300.00,'Confirmed'),
(102,1,2,'2026-10-10 10:05:00',220.00,'Confirmed'),
(103,3,3,'2026-10-10 11:20:00',300.00,'Confirmed'),
(104,4,4,'2026-10-10 12:10:00',150.00,'Confirmed'),
(105,5,5,'2026-10-10 13:00:00',440.00,'Confirmed'),
(106,6,6,'2026-10-10 14:25:00',300.00,'Confirmed'),
(107,7,9,'2026-10-10 15:40:00',220.00,'Confirmed'),
(108,8,16,'2026-10-10 16:55:00',300.00,'Confirmed');

-- BOOKING_SEATS: 10
-- screen_id must match both the show and the seat.
INSERT INTO booking_seats
(booking_seat_id, booking_id, show_id, screen_id, seat_id, price_at_booking)
VALUES
(1001,101,1,1,1,150.00),
(1002,101,1,1,2,150.00),
(1003,102,2,1,6,220.00),
(1004,103,3,1,9,300.00),
(1005,104,4,1,3,150.00),
(1006,105,5,2,17,220.00),
(1007,105,5,2,18,220.00),
(1008,106,6,2,22,300.00),
(1009,107,9,3,29,220.00),
(1010,108,16,4,45,300.00);

-- ============================================================
-- 4. FOUR INDEXES
-- Unique constraints and primary keys already create indexes.
-- These four additional indexes target common search patterns.
-- ============================================================

CREATE INDEX idx_movies_title
    ON movies(title);

CREATE INDEX idx_shows_movie_date
    ON shows(movie_id, show_date);

CREATE INDEX idx_bookings_customer_date
    ON bookings(customer_id, booking_date);

CREATE INDEX idx_seats_screen_type
    ON seats(screen_id, seat_type);

-- ============================================================
-- 5. FOUR TRIGGERS
-- ============================================================

DELIMITER $$

-- TRIGGER 1: Prevent adding seats to cancelled bookings.
CREATE TRIGGER trg_booking_seats_before_insert
BEFORE INSERT ON booking_seats
FOR EACH ROW
BEGIN
    DECLARE v_status VARCHAR(20);

    SELECT status
    INTO v_status
    FROM bookings
    WHERE booking_id = NEW.booking_id;

    IF v_status = 'Cancelled' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Cannot add seats to a cancelled booking';
    END IF;
END$$

-- TRIGGER 2: Recalculate total after inserting a seat.
CREATE TRIGGER trg_booking_seats_after_insert
AFTER INSERT ON booking_seats
FOR EACH ROW
BEGIN
    UPDATE bookings
    SET total_amount = (
        SELECT COALESCE(SUM(price_at_booking), 0)
        FROM booking_seats
        WHERE booking_id = NEW.booking_id
    )
    WHERE booking_id = NEW.booking_id;
END$$

-- TRIGGER 3: Recalculate total after deleting a seat.
CREATE TRIGGER trg_booking_seats_after_delete
AFTER DELETE ON booking_seats
FOR EACH ROW
BEGIN
    UPDATE bookings
    SET total_amount = (
        SELECT COALESCE(SUM(price_at_booking), 0)
        FROM booking_seats
        WHERE booking_id = OLD.booking_id
    )
    WHERE booking_id = OLD.booking_id;
END$$

-- TRIGGER 4: Recalculate totals when a seat record changes.
CREATE TRIGGER trg_booking_seats_after_update
AFTER UPDATE ON booking_seats
FOR EACH ROW
BEGIN
    UPDATE bookings
    SET total_amount = (
        SELECT COALESCE(SUM(price_at_booking), 0)
        FROM booking_seats
        WHERE booking_id = OLD.booking_id
    )
    WHERE booking_id = OLD.booking_id;

    IF NEW.booking_id <> OLD.booking_id THEN
        UPDATE bookings
        SET total_amount = (
            SELECT COALESCE(SUM(price_at_booking), 0)
            FROM booking_seats
            WHERE booking_id = NEW.booking_id
        )
        WHERE booking_id = NEW.booking_id;
    END IF;
END$$

DELIMITER ;

-- ============================================================
-- 6. FOUR VIEWS
-- ============================================================

-- VIEW 1: Movie show schedule.
CREATE VIEW v_movie_show_schedule AS
SELECT
    m.movie_id,
    m.title,
    m.genre,
    m.language,
    sh.show_id,
    sh.show_date,
    sh.show_time,
    sc.screen_name,
    sc.theater_name,
    sc.location
FROM movies m
JOIN shows sh ON m.movie_id = sh.movie_id
JOIN screens sc ON sh.screen_id = sc.screen_id;

-- VIEW 2: Booking details with customer, movie and show.
CREATE VIEW v_booking_details AS
SELECT
    b.booking_id,
    c.customer_name,
    c.email,
    m.title AS movie_title,
    sh.show_date,
    sh.show_time,
    sc.theater_name,
    sc.screen_name,
    b.booking_date,
    b.total_amount,
    b.status
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN shows sh ON b.show_id = sh.show_id
JOIN movies m ON sh.movie_id = m.movie_id
JOIN screens sc ON sh.screen_id = sc.screen_id;

-- VIEW 3: Seat inventory and booked-seat counts for each show.
CREATE VIEW v_show_seat_inventory AS
SELECT
    sh.show_id,
    m.title AS movie_title,
    sh.show_date,
    sh.show_time,
    sc.screen_id,
    sc.screen_name,
    sc.total_seats,
    COUNT(DISTINCT CASE
        WHEN b.status IN ('Confirmed', 'Pending')
        THEN bs.seat_id
    END) AS booked_seats,
    sc.total_seats - COUNT(DISTINCT CASE
        WHEN b.status IN ('Confirmed', 'Pending')
        THEN bs.seat_id
    END) AS available_seats
FROM shows sh
JOIN movies m ON sh.movie_id = m.movie_id
JOIN screens sc ON sh.screen_id = sc.screen_id
LEFT JOIN booking_seats bs ON sh.show_id = bs.show_id
LEFT JOIN bookings b ON bs.booking_id = b.booking_id
GROUP BY
    sh.show_id,
    m.title,
    sh.show_date,
    sh.show_time,
    sc.screen_id,
    sc.screen_name,
    sc.total_seats;

-- VIEW 4: Confirmed revenue grouped by movie.
CREATE VIEW v_revenue_by_movie AS
SELECT
    m.movie_id,
    m.title,
    COUNT(DISTINCT b.booking_id) AS confirmed_bookings,
    COALESCE(SUM(b.total_amount), 0.00) AS total_revenue
FROM movies m
LEFT JOIN shows sh ON m.movie_id = sh.movie_id
LEFT JOIN bookings b
    ON sh.show_id = b.show_id
    AND b.status = 'Confirmed'
GROUP BY m.movie_id, m.title;

-- ============================================================
-- 7. FOUR STORED PROCEDURES
-- ============================================================

DELIMITER $$

-- PROCEDURE 1: Search movies by title.
CREATE PROCEDURE sp_search_movies(IN p_keyword VARCHAR(100))
BEGIN
    SELECT movie_id, title, genre, duration_minutes,
           language, release_date
    FROM movies
    WHERE title LIKE CONCAT('%', p_keyword, '%')
    ORDER BY title;
END$$

-- PROCEDURE 2: List all shows on a specified date.
CREATE PROCEDURE sp_get_shows_by_date(IN p_show_date DATE)
BEGIN
    SELECT *
    FROM v_movie_show_schedule
    WHERE show_date = p_show_date
    ORDER BY show_time, theater_name, screen_name;
END$$

-- PROCEDURE 3: List available seats for a show.
CREATE PROCEDURE sp_get_available_seats(IN p_show_id INT)
BEGIN
    SELECT
        s.seat_id,
        s.seat_number,
        s.seat_type,
        s.price
    FROM shows sh
    JOIN seats s ON s.screen_id = sh.screen_id
    WHERE sh.show_id = p_show_id
      AND NOT EXISTS (
          SELECT 1
          FROM booking_seats bs
          JOIN bookings b ON b.booking_id = bs.booking_id
          WHERE bs.show_id = p_show_id
            AND bs.seat_id = s.seat_id
            AND b.status IN ('Confirmed', 'Pending')
      )
    ORDER BY s.seat_number;
END$$

-- PROCEDURE 4: Create a booking for one seat.
-- The unique constraint prevents duplicate reservations.
-- The trigger calculates the booking total automatically.
CREATE PROCEDURE sp_book_one_seat(
    IN p_booking_id INT,
    IN p_customer_id INT,
    IN p_show_id INT,
    IN p_seat_id INT
)
BEGIN
    DECLARE v_price DECIMAL(8,2) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT s.price
    INTO v_price
    FROM seats s
    JOIN shows sh ON sh.screen_id = s.screen_id
    WHERE sh.show_id = p_show_id
      AND s.seat_id = p_seat_id;

    IF v_price IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Seat does not belong to the selected show screen';
    END IF;

    INSERT INTO bookings (
        booking_id,
        customer_id,
        show_id,
        booking_date,
        total_amount,
        status
    )
    VALUES (
        p_booking_id,
        p_customer_id,
        p_show_id,
        NOW(),
        0.00,
        'Confirmed'
    );

    INSERT INTO booking_seats (
        booking_seat_id,
        booking_id,
        show_id,
        screen_id,
        seat_id,
        price_at_booking
    )
    SELECT
        (
            SELECT COALESCE(MAX(x.booking_seat_id), 0) + 1
            FROM booking_seats x
        ),
        p_booking_id,
        sh.show_id,
        sh.screen_id,
        s.seat_id,
        v_price
    FROM shows sh
    JOIN seats s ON s.screen_id = sh.screen_id
    WHERE sh.show_id = p_show_id
      AND s.seat_id = p_seat_id;

    COMMIT;

    SELECT
        booking_id,
        customer_id,
        show_id,
        total_amount,
        status
    FROM bookings
    WHERE booking_id = p_booking_id;
END$$

DELIMITER ;
-- select * from movies;
select title, genre from movies; 
SELECT * FROM customers;
select customer_name as name from customers;
SELECT COUNT(*) AS total_movies FROM movies;
select count(title) as cinema from movies;
SELECT seat_type, COUNT(*) AS total_seats
FROM seats
GROUP BY seat_type;

SELECT title FROM movies
WHERE language = 'Telugu';

SELECT title, duration_minutes
FROM movies
WHERE duration_minutes > 140;

select title
from movies
where genre != "Romance";

SELECT * FROM movies
WHERE release_date BETWEEN '2025-01-01' AND '2026-12-31';


SELECT * FROM movies
WHERE title LIKE 'P%';

select * from bookings
WHERE status IN ('Confirmed', 'Pending');

select * from bookings;


SELECT title, duration_minutes
FROM movies
ORDER BY duration_minutes DESC;

SELECT COUNT(*) AS total_bookings
FROM bookings;

select * from bookings;

SELECT SUM(total_amount) AS total_revenue
FROM bookings
WHERE status = 'Confirmed';

select * from seats;

SELECT AVG(price) AS average_seat_price
FROM seats;

SELECT MIN(price) AS minimum_price,
       MAX(price) AS maximum_price
FROM seats;

select * from bookings;
SELECT status, COUNT(*) AS booking_count
FROM bookings
GROUP BY status;

SELECT screen_id, COUNT(*) AS seat_count
FROM seats
GROUP BY screen_id
HAVING COUNT(*) > 10;

select * from bookings;

SELECT customer_id, COUNT(*) AS booking_count
FROM bookings
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT sh.movie_id,
       m.title,
       SUM(b.total_amount) AS revenue
FROM movies m
JOIN shows sh ON m.movie_id = sh.movie_id
JOIN bookings b ON sh.show_id = b.show_id
WHERE b.status = 'Confirmed'
GROUP BY sh.movie_id, m.title
HAVING SUM(b.total_amount) > 200;

SELECT c.customer_id, c.customer_name, b.booking_id
FROM customers c
LEFT JOIN bookings b
    ON c.customer_id = b.customer_id;

SELECT m.movie_id, m.title
FROM movies m
LEFT JOIN shows sh ON m.movie_id = sh.movie_id
LEFT JOIN bookings b ON sh.show_id = b.show_id
WHERE b.booking_id IS NULL;

SELECT m.movie_id, m.title,
       sh.show_id,
       b.booking_id
FROM movies m
LEFT JOIN shows sh ON m.movie_id = sh.movie_id
LEFT JOIN bookings b ON sh.show_id = b.show_id
ORDER BY m.movie_id, sh.show_id;
