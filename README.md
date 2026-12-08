### 1. Database and Table Creation

-   `CREATE DATABASE`
-   `USE`
-   `CREATE TABLE`
-   `SHOW TABLES`

### 2. Data Manipulation

-   `INSERT INTO`
-   `UPDATE`
-   `DELETE`
-   `SELECT`

### 3. Searching and Filtering

-   `WHERE`
-   `AND`, `OR`, `NOT`
-   `DISTINCT`
-   `LIKE` and comparison conditions where applicable

### 4. SQL Clauses

-   `GROUP BY`
-   `HAVING`
-   `ORDER BY`
-   `LIMIT`

### 5. Aggregate Functions

-   `SUM()`
-   `AVG()`
-   `MAX()`
-   `MIN()`
-   `COUNT()`

### 6. Join Operations

-   `INNER JOIN`
-   `LEFT JOIN`
-   `RIGHT JOIN`
-   `UNION`

### 7. Subqueries

-   Subqueries with aggregate calculations
-   Grouped results with `HAVING`

### 8. Date and Time Functions

-   `NOW()`
-   `CURDATE()`
-   `MONTH()`
-   `DATEDIFF()`
-   `DATE_FORMAT()`

### 9. String Functions

-   `UPPER()`
-   `LOWER()`
-   `TRIM()`
-   `REPLACE()`
-   `LENGTH()`

### 10. Keys and Relationships

-   Primary Key
-   Foreign Key
-   Unique constraint

------------------------------------------------------------------------

## ⚙️ How to Run the Project

1.  Install **MySQL Server** and open **MySQL Workbench**.

2.  Open the provided `Smart_Event_Management_System.sql` file.

3.  Execute the database creation and selection statements:

    ``` sql
    CREATE DATABASE smart_event_management;
    USE smart_event_management;
    ```

4.  Run the `CREATE TABLE` statements to create all six tables.

5.  Execute the `INSERT INTO` statements to add sample records.

6.  Run the `SELECT` queries to view the records.

7.  Execute the remaining sections to practice updates, deletes,
    filtering, joins, subqueries, and SQL functions.

> **Important:** Run the statements in the correct order. Create the
> parent tables (`Venues` and `Organizers`) before `Events`, and create
> `Events` and `Attendees` before `Ticket_Bookings`. Create
> `Ticket_Bookings` before `Payments`, because the foreign keys depend
> on these tables.

------------------------------------------------------------------------

## 📁 Project File

``` text
Smart-Event-Management-System/
│
├── Smart_Event_Management_System.sql
└── README.md
```

------------------------------------------------------------------------

## 📸 Screenshots

Add your MySQL Workbench screenshots in this section after running the
project. Save the image files in your GitHub repository using the
filenames below.

### 1. Database and Tables

![Database and Tables](screenshots/database-tables.png)

### 2. Insert Records

![Insert Records](screenshots/insert-records.png)

### 3. Update and Delete Records

![Update and Delete](screenshots/update-delete.png)

### 4. Search and Filter Queries

![Search and Filter](screenshots/search-filter.png)

### 5. Join Operations

![Join Operations](screenshots/joins.png)

### 6. Aggregate Functions and Subqueries

![Aggregate Functions and
Subqueries](screenshots/aggregate-subqueries.png)

------------------------------------------------------------------------

## 📊 Sample Project Data

The SQL script includes sample records for: - 5 venues - 5 organizers -
9 events - 9 attendees - 9 ticket bookings - 9 payment records

The script also includes additional INSERT, UPDATE, and DELETE examples
using record ID `100`.

------------------------------------------------------------------------

## 🎓 Learning Outcomes

By completing this project, you can practice:

-   Designing a relational database.
-   Creating tables with primary and foreign keys.
-   Inserting, updating, and deleting records.
-   Retrieving information from multiple related tables.
-   Writing grouped queries and subqueries.
-   Using SQL aggregate, date/time, and string functions.
-   Understanding relationships between database tables.

------------------------------------------------------------------------

## 👩‍💻 Author

**Your Name**

------------------------------------------------------------------------

## ⭐ Support

If you find this project useful for learning MySQL and SQL concepts,
consider giving the repository a ⭐ on GitHub.
