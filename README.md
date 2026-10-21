# Movie Ticket Management System Database

A robust, fully normalized relational database designed for a cinema seat and ticket booking system. Built using MySQL, this project includes comprehensive schema definitions, sample data, and advanced programmable objects (Views, Stored Procedures, Triggers, and Indexes) to manage movies, screens, shows, seats, customers, and bookings.

## 🗄️ Database Schema Overview

The database (`movie_ticket_management`) consists of 7 interconnected tables ensuring high data integrity through Primary Keys, Foreign Keys, and Unique Constraints:

1. **`movies`**: Stores movie metadata (title, genre, duration, language, release date).
2. **`screens`**: Details about cinema screens/auditoriums (theater name, total capacity, location).
3. **`customers`**: Customer profiles and contact information.
4. **`shows`**: Maps movies to screens at specific dates and times. Prevents double-booking a screen at the same time.
5. **`seats`**: Physical seating inventory per screen, categorized by type (Regular, Premium, Recliner) with base pricing.
6. **`bookings`**: Header table for customer reservations, tracking overall status and auto-calculated total amounts.
7. **`booking_seats`**: Junction table mapping specific seats to a booking for a specific show. Prevents double-booking the exact same seat for a single show.

## 🚀 Advanced Database Features

This project leverages advanced MySQL features to automate business logic and optimize data retrieval.

### ⚡ Indexes (Performance Optimization)
Custom indexes are applied to frequent search paths to speed up query execution:
* `idx_movies_title`: Fast movie searches by name.
* `idx_shows_movie_date`: Optimizes filtering shows by movie and date.
* `idx_bookings_customer_date`: Speeds up customer booking history lookups.
* `idx_seats_screen_type`: Optimizes seat filtering.

### 🔄 Triggers (Automated Business Logic)
Triggers handle automatic price calculations and enforce strict state rules:
* `trg_booking_seats_before_insert`: Prevents adding seats to a 'Cancelled' booking.
* `trg_booking_seats_after_insert`: Automatically recalculates and updates the `total_amount` in the `bookings` table when a seat is added.
* `trg_booking_seats_after_delete`: Recalculates the total when a seat is removed.
* `trg_booking_seats_after_update`: Recalculates the total if seat pricing or assignment changes.

### 📊 Views (Standardized Reporting)
Pre-compiled queries for complex reporting:
* `v_movie_show_schedule`: A unified calendar view of all upcoming shows.
* `v_booking_details`: A comprehensive ledger joining customer, movie, show, and booking data.
* `v_show_seat_inventory`: Real-time telemetry on booked vs. available seats per show.
* `v_revenue_by_movie`: Aggregated box office revenue and booking counts per movie.

### 🛠️ Stored Procedures (Reusable Actions)
Safe, parameterized operations for application integration:
* `sp_search_movies(keyword)`: Finds movies matching a text string.
* `sp_get_shows_by_date(date)`: Retrieves the full schedule for a specific day.
* `sp_get_available_seats(show_id)`: Returns all unbooked seats for a specific show.
* `sp_book_one_seat(booking_id, customer_id, show_id, seat_id)`: A transactional procedure that safely reserves a seat, validates the price, creates the booking header (if new), and relies on triggers to calculate totals.

## 📦 Sample Dataset Included

The initialization script comes with a realistic starter dataset to immediately test queries:
* **4 Movies**
* **4 Screens** (12 seats each: 4 Regular, 4 Premium, 4 Recliner)
* **48 Seats** Total
* **16 Shows** (4 shows per screen)
* **8 Customers**
* **8 Bookings** (with 10 associated seat reservations)

## 💻 Setup Instructions

1. Install a MySQL server (e.g., MySQL Community Server, XAMPP, or MariaDB).
2. Open your preferred SQL client (MySQL Workbench, DBeaver, DataGrip, or CLI).
3. Open the provided `.sql` script file.
4. Execute the entire script. It will automatically:
   * Create the database (`movie_ticket_management`).
   * Build all tables with constraints.
   * Insert the sample data.
   * Generate all Indexes, Triggers, Views, and Stored Procedures.
5. You can now test the views (e.g., `SELECT * FROM v_show_seat_inventory;`) or call the procedures (e.g., `CALL sp_get_shows_by_date('2026-10-12');`).
```eof

The README file has been successfully generated. It provides a clean, professional overview of the database structure, its programmable objects, and instructions for setup. Let me know if you'd like to add any specific sections to it!
