# Greenfield University – Student Registration Database

## Project Overview

This project involves designing and implementing a relational database for **Greenfield University** to manage student registration and academic records.

The database was developed as part of the CSE123: Fundamentals of Database Management Systems course at the University of Edenberg.

The system provides a structured way to manage students, lecturers, departments, courses, and student enrolments using MySQL.

## Objectives

- Design a relational database for student registration.
- Identify entities, attributes, primary keys, and foreign keys.
- Establish relationships between database tables.
- Apply database normalization up to Boyce-Codd Normal Form (BCNF).
- Implement the database using MySQL.
- Demonstrate SQL queries for retrieving and managing information.

## Database Design

The database consists of five main entities:

| Entity | Description |
|---|---|
| Department | Stores university department information. |
| Lecturer | Stores lecturer details and department assignments. |
| Student | Stores student personal and academic information. |
| Course | Stores course details and assigned lecturers. |
| Enrolment | Records student course registrations and marks. |

### Entity Relationships

- One department can employ many lecturers.
- One department can have many students.
- One department can manage many courses.
- One lecturer can teach multiple courses.
- One student can have multiple enrolments.
- One course can have multiple enrolments.

The Enrolment table connects students and courses.

## Database Implementation

**Database Management System:** MySQL

**Database Name:** `greenfield_db`

The implementation includes:

- Primary key constraints.
- Foreign key constraints.
- Unique constraints.
- Check constraints.
- Referential integrity rules.
- Sample records for testing.

### Sample Data

| Table | Number of Records |
|---|---:|
| Department | 5 |
| Lecturer | 6 |
| Student | 8 |
| Course | 8 |
| Enrolment | 21 |
| **Total** | **48** |

## SQL Concepts Demonstrated

The project demonstrates seven required query types:

1. **Table creation and modification** – `CREATE TABLE`, `ALTER TABLE`
2. **Data manipulation** – `INSERT`, `UPDATE`, `DELETE`
3. **Data retrieval and filtering** – `SELECT`, `WHERE`, `ORDER BY`
4. **Aggregate functions** – `COUNT()`, `SUM()`, `AVG()`, `GROUP BY`
5. **Table joins** – `INNER JOIN`, `LEFT JOIN`
6. **Subqueries** – Queries inside other queries
7. **Views** – `CREATE VIEW`

### Additional SQL Features

- Index creation.
- Stored procedures.
- Transactions and rollback operations.

## How to Run the Project

1. Install MySQL Server or MySQL Workbench.
2. Download or clone this repository.
3. Open the `database.sql` file in MySQL Workbench.
4. Execute the SQL script.
5. Run the sample queries to explore the database.

**Important:** The script begins by dropping an existing database named `greenfield_db`. Back up any existing database with that name before executing it.

## Project Files

| File | Description |
|---|---|
| `database.sql` | Complete SQL database implementation, sample data, and queries. |
| `presentation.pptx` | Project presentation explaining the database design and implementation. |
| `README.md` | Project documentation. |

## Learning Outcomes

Through this project, I gained practical experience in:

- Relational database design.
- Entity Relationship modelling.
- Primary and foreign key implementation.
- Database normalization.
- SQL data manipulation and retrieval.
- Aggregate functions and joins.
- Subqueries, views, and transactions.

## Author

**Joshua Makwale**

- Student ID: 202650001022
- Course: CSE123 – Fundamentals of Database Management Systems
- Institution: University of Edenberg
- Field: Computer Science

---

*This project was developed for academic learning and practical database management experience.*
