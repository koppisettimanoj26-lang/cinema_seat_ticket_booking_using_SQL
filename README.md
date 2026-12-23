# Cinema Seat Booking Management System

### SQL-Based Cinema Database Management Project

The Cinema Seat Booking Management System is a database project designed to manage cinema operations, including movies, screens, show schedules, seats, customers, and ticket bookings.

The project uses relational database concepts to organise cinema information, maintain relationships between tables, and manage booking records efficiently.

The database is designed around a cinema booking workflow where customers can view available shows and book seats for their selected movie.

---

## 1. Problem Statement

Managing cinema operations requires maintaining information about movies, screens, show timings, seats, customers, and bookings.

Without a properly structured database, cinema management can face challenges such as:

- Maintaining movie and screen information.
- Organising multiple shows throughout the day.
- Managing seat availability.
- Maintaining customer and booking records.
- Preventing inconsistent or unrelated records.
- Retrieving booking information efficiently.

A relational database provides a structured approach to managing these operations while maintaining data integrity.

## 2. Proposed Solution

The Cinema Seat Booking Management System provides a relational database solution using SQL.

The database is organised into separate tables connected through primary keys and foreign keys.

The system manages:

- Movie information.
- Cinema screen details.
- Show schedules.
- Seat information.
- Customer records.
- Booking details.
- Individual seats associated with bookings.

SQL queries and database objects are used to retrieve, manage, and organise the information.

## 3. Key Features

- **Movie Management:** Maintain movie information such as movie names and related details.
- **Screen Management:** Organise cinema screens and their associated movie schedules.
- **Show Management:** Manage four shows per day.
- **Seat Management:** Maintain seat records for cinema screens.
- **Customer Management:** Store customer information.
- **Booking Management:** Maintain customer booking records.
- **Multiple Seat Bookings:** Associate multiple seats with a single booking.
- **Relational Integrity:** Use primary keys and foreign keys to maintain relationships.
- **SQL Operations:** Perform data insertion, updating, deletion, and retrieval.
- **Database Objects:** Work with indexes, views, stored procedures, and triggers.

### Sample Movie Records

The project includes movie examples such as:

- Sahasam
- Pushpa 2
- Mahendragiri Varahi
- Romanchakam

## 4. Technology Stack

### Database

| Technology | Purpose |
|---|---|
| MySQL | Relational database management system. |
| SQL | Creating, managing, and querying database records. |
| MySQL Workbench | Database development and query execution, if used. |

### SQL Concepts

| Concept | Purpose |
|---|---|
| DDL | Creating and modifying database structures. |
| DML | Inserting, updating, and deleting records. |
| DQL | Retrieving records using SELECT queries. |
| Primary Keys | Uniquely identifying records. |
| Foreign Keys | Establishing relationships between tables. |
| Joins | Retrieving related information from multiple tables. |
| Subqueries | Using queries inside other queries. |
| CTEs | Organising complex queries into reusable result sets. |
| Window Functions | Performing calculations across related rows. |
| Views | Creating reusable virtual tables. |
| Stored Procedures | Organising reusable SQL operations. |
| Triggers | Executing database logic in response to specified events. |
| Indexes | Improving data retrieval performance. |
| Normalization | Reducing unnecessary data duplication. |

## 5. System Architecture

The database follows a relational structure in which different tables represent individual cinema entities.

```text
              CINEMA MANAGEMENT SYSTEM
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
        Movies         Screens        Customers
          |              |
          |              v
          |            Shows
          |              |
          |              v
          |            Seats
          |              |
          +--------------+
                         |
                         v
                      Bookings
                         |
                         v
                   Booking_Seats
```

The database uses relationships between tables to organise cinema information and booking records.

## 6. Database Design and Core Workflows

### Database Tables

The project contains the following main tables:

| Table | Responsibility |
|---|---|
| `movies` | Stores movie information. |
| `screens` | Stores cinema screen details. |
| `shows` | Maintains movie show schedules. |
| `seats` | Stores seat information for screens. |
| `customers` | Maintains customer details. |
| `bookings` | Stores customer booking records. |
| `booking_seats` | Connects bookings with their selected seats. |

### Important Business Rules

1. Each screen is associated with only one movie at a time.
2. Four shows are scheduled per day.
3. Customers can book multiple seats.
4. Each booking is associated with a customer.
5. Booking and seat relationships are maintained through the `booking_seats` table.
6. Primary and foreign keys help maintain relational integrity.

### Core Database Workflow

**1. Movie and Screen Management**

Movie and screen information is maintained in their respective tables.

**2. Show Scheduling**

Show records connect movies and screens with their scheduled show details.

**3. Seat Management**

Seats are maintained separately and associated with their respective screens.

**4. Customer Registration**

Customer information is stored in the `customers` table.

**5. Ticket Booking**

Booking details are stored in the `bookings` table.

**6. Seat Selection**

The `booking_seats` table connects a booking with one or more selected seats.

**7. Booking Retrieval**

SQL joins can be used to retrieve customer, movie, show, and seat information associated with a booking.

## 7. SQL Query Implementation

The project provides practical experience with SQL queries and relational database operations.

### Basic SQL Operations

- CREATE
- INSERT
- SELECT
- UPDATE
- DELETE
- ALTER

### Advanced SQL Operations

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Aggregate Functions
- GROUP BY
- HAVING
- ORDER BY

### Database Objects

- Views
- Stored Procedures
- Triggers
- Indexes

These concepts help organise database logic, retrieve related information, and manage records efficiently.

## 8. Project Folder Structure

An example repository structure is shown below. Adjust the filenames to match the actual SQL files in your repository.

```text
cinema_seat_ticket_booking/
│
├── database/
│   ├── create_tables.sql
│   ├── insert_data.sql
│   ├── queries.sql
│   ├── views.sql
│   ├── procedures.sql
│   ├── triggers.sql
│   └── indexes.sql
│
├── screenshots/
│
└── README.md
```

The structure separates table creation, sample data, queries, and database objects for easier maintenance.

## 9. Installation and Local Setup

### Prerequisites

Install the following:

- MySQL Server
- MySQL Workbench (optional)
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/koppisettimanoj26-lang/cinema_seat_ticket_booking.git
cd cinema_seat_ticket_booking
```

### Step 2: Open MySQL Workbench

Open MySQL Workbench and connect to your local MySQL server.

### Step 3: Create a Database

```sql
CREATE DATABASE cinema_seat_booking;
```

Select the database:

```sql
USE cinema_seat_booking;
```

### Step 4: Create Database Tables

Execute the SQL script containing the table creation statements.

Create the required tables:

- movies
- screens
- shows
- seats
- customers
- bookings
- booking_seats

### Step 5: Insert Sample Data

Execute the sample data insertion queries to populate the database.

### Step 6: Execute SQL Queries

Run the project queries to explore movie details, show schedules, customer bookings, and seat information.

### Step 7: Verify Database Objects

Execute the scripts for views, stored procedures, triggers, and indexes, where included in the project.

## 10. Challenges and Lessons Learned

### Understanding Table Relationships

**Challenge:** Designing relationships between movies, screens, shows, seats, customers, and bookings.

**Learning:** Understood how primary keys and foreign keys connect related tables and maintain data integrity.

### Managing Multiple Seat Bookings

**Challenge:** Representing multiple selected seats under a single booking.

**Learning:** Used a separate `booking_seats` table to establish a relationship between bookings and seats.

### Database Normalization

**Challenge:** Organising information without unnecessary duplication.

**Learning:** Improved understanding of relational database design and normalization.

### Writing Complex SQL Queries

**Challenge:** Retrieving information from multiple related tables.

**Learning:** Practised joins, subqueries, CTEs, aggregate functions, and window functions.

### Understanding Database Objects

**Challenge:** Understanding how indexes, views, stored procedures, and triggers support database operations.

**Learning:** Gained practical exposure to reusable SQL logic and database management concepts.

## 11. Current Limitations

- The project primarily focuses on relational database design and SQL operations.
- It does not include a dedicated frontend application.
- It does not include a separate backend API application.
- Real-time seat availability and concurrent booking behaviour would require additional application-level or database transaction handling.
- Production deployment and security configuration would require further work.

## 12. Future Improvements

- Develop a frontend application for cinema ticket booking.
- Integrate a backend API for database operations.
- Implement real-time seat availability.
- Improve booking validation and duplicate seat booking prevention.
- Introduce transaction handling for booking operations.
- Add customer authentication and authorisation.
- Generate booking reports and revenue summaries.
- Improve query performance through indexing and query optimisation.
- Add automated database testing.

## 13. Project Status

**Status:** SQL database project developed for practical learning.

The project demonstrates relational database design and practical SQL concepts through a cinema seat booking use case.

It provides hands-on experience with table relationships, data integrity, SQL queries, and database objects.

## 14. Author

**Developer:** K. Manoj Kumar

**GitHub:** [koppisettimanoj26-lang](https://github.com/koppisettimanoj26-lang)

**Project Repository:** [Cinema Seat Ticket Booking](https://github.com/koppisettimanoj26-lang/cinema_seat_ticket_booking)
