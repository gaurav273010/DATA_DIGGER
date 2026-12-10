# SQL Data Digger

## Subtitle of the Project

A simple MySQL project that creates, manages, retrieves, updates, and analyzes relational database records using SQL queries.

## About the Project

This project is a beginner-friendly MySQL program that demonstrates database creation and management through SQL queries. The database contains four related tables: customers, orders, products, and order_details.

The program allows the user to perform the following operations:

* Create a database named `data_digger`.
* Create four relational tables: `customers`, `orders`, `products`, and `order_details`.
* Insert at least 5 sample records into the Customers table.
* Insert at least 5 sample records into the Orders table.
* Insert at least 5 sample records into the Products table.
* Insert at least 5 sample records into the OrderDetails table.
* Retrieve all records from the tables.
* Update a customer's address.
* Delete a customer using `customer_id`.
* Display customers whose name is 'Alice'.
* Retrieve an order using `order_id`.
* Update an order's total amount.
* Retrieve orders placed in the last 7 days.
* Find the highest, lowest, and average order amount using aggregate functions.
* Delete an order using `order_id`.
* Display products in descending order of price.
* Update the price of a specific product.
* Delete products whose stock is zero.
* Retrieve products whose price is between 3000 and 5000.
* Find the most expensive and cheapest product using `MAX()` and `MIN()`.
* Retrieve order details for a specific order.
* Calculate total revenue using `SUM()`.
* Retrieve the top 3 most ordered products using `GROUP BY`, `SUM()`, `ORDER BY`, and `LIMIT`.
* Count the number of order-detail records and calculate the total quantity sold for a specific product.

The project is organized using four relational tables. The `orders` table is connected to the `customers` table through a foreign key. The `order_details` table is connected to both the `orders` and `products` tables through foreign keys.

The project uses MySQL to create and manage the database. SQL commands are used to insert, retrieve, update, delete, filter, sort, and analyze records.

The program follows a structured workflow from database creation to table creation, data insertion, data retrieval, record modification, deletion, and aggregate analysis.

## Features

* Creates a database named `data_digger`.
* Creates four relational tables: `customers`, `orders`, `products`, and `order_details`.
* Uses primary keys and foreign keys to establish relationships between tables.
* Uses `AUTO_INCREMENT` for automatically generated primary key values.
* Inserts 5 sample records into each table.
* Displays all records using `SELECT`.
* Updates a customer's address.
* Deletes a customer using `customer_id`.
* Retrieves customers by name.
* Retrieves orders using `order_id`.
* Updates an order's total amount.
* Retrieves orders placed within the last 7 days.
* Calculates the highest, lowest, and average order amount.
* Deletes an order using `order_id`.
* Sorts products by price in descending order.
* Updates the price of a specific product.
* Deletes products whose stock is zero.
* Filters products using the `BETWEEN` operator.
* Finds the most expensive and cheapest products.
* Retrieves order details for a specific order.
* Calculates total revenue using `SUM()`.
* Retrieves the top 3 most ordered products without using JOIN or subqueries.
* Counts order-detail records using `COUNT()`.
* Calculates the total quantity sold using `SUM()`.

## Concepts Used

* Variables and data types.
* Database creation and selection.
* Relational Database Management System (RDBMS).
* Structured Query Language (SQL).
* MySQL.
* Tables, rows, and columns.
* Primary keys.
* Foreign keys.
* `AUTO_INCREMENT`.
* `NOT NULL` constraint.
* `UNIQUE` constraint.
* Data insertion using `INSERT INTO`.
* Data retrieval using `SELECT`.
* Data modification using `UPDATE`.
* Data deletion using `DELETE`.
* Filtering records using `WHERE`.
* Sorting records using `ORDER BY`.
* Filtering ranges using `BETWEEN`.
* Aggregate functions.
* Grouping records using `GROUP BY`.
* Limiting results using `LIMIT`.
* Date calculations using `CURDATE()` and `INTERVAL`.
* Calculating totals using `SUM()`.
* Counting records using `COUNT()`.
* Finding maximum and minimum values using `MAX()` and `MIN()`.
* Calculating averages using `AVG()`.
* Relational database design.
* Referential integrity using foreign keys.

## Built-in Functions and Methods Used

* `DROP DATABASE IF EXISTS`
* `CREATE DATABASE`
* `USE`
* `CREATE TABLE`
* `INSERT INTO`
* `VALUES`
* `SELECT`
* `UPDATE`
* `DELETE`
* `WHERE`
* `ORDER BY`
* `BETWEEN`
* `AUTO_INCREMENT`
* `PRIMARY KEY`
* `FOREIGN KEY`
* `NOT NULL`
* `UNIQUE`
* `CURDATE()`
* `INTERVAL`
* `MAX()`
* `MIN()`
* `AVG()`
* `SUM()`
* `COUNT()`
* `GROUP BY`
* `LIMIT`
* `AS`

## Technology Used

* MySQL
* SQL
* MySQL Workbench
* Visual Studio Code (VS Code)
* Git
* GitHub

## About the Database

The database `data_digger` contains four relational tables.

| Table | Description |
|---|---|
| customers | Stores customer information. |
| orders | Stores customer order information. |
| products | Stores product names, prices, and stock quantities. |
| order_details | Stores product details for each order, including quantity and subtotal. |

### Customers Table

Fields:

* `customer_id` - Unique customer ID (Primary Key, Auto Increment).
* `name` - Customer name.
* `email` - Customer email address (Unique).
* `address` - Customer address.

### Orders Table

Fields:

* `order_id` - Unique order ID (Primary Key, Auto Increment).
* `customer_id` - ID of the customer who placed the order (Foreign Key).
* `order_date` - Date of the order.
* `total_amt` - Total amount of the order.

### Products Table

Fields:

* `product_id` - Unique product ID (Primary Key, Auto Increment).
* `product_name` - Name of the product.
* `price` - Price of the product.
* `stock` - Available product quantity.

### Order Details Table

Fields:

* `order_detail_id` - Unique order detail ID (Primary Key, Auto Increment).
* `order_id` - Related order ID (Foreign Key).
* `product_id` - Related product ID (Foreign Key).
* `quantity` - Number of units ordered.
* `sub_total` - Subtotal amount for the product entry.

## How to Run

### Step 1: Install MySQL

Download and install MySQL from the official website:

https://dev.mysql.com/downloads/

### Step 2: Install MySQL Workbench

Download and install MySQL Workbench to write and execute SQL queries:

https://dev.mysql.com/downloads/workbench/

### Step 3: Open the Project

Open the project folder `SQL Data Digger` in Visual Studio Code or open the SQL file directly in MySQL Workbench.

### Step 4: Open the SQL File

Open the `data_digger.sql` file in MySQL Workbench.

### Step 5: Execute the Queries

Execute the SQL queries from top to bottom. The script first drops the existing `data_digger` database if it exists, creates a new database, creates the four tables, inserts sample records, and performs the required operations.

**Important:** The first query, `DROP DATABASE IF EXISTS data_digger;`, permanently removes the existing database and its data before recreating it. Make sure you do not have data that you need to keep.

### Step 6: Check the Database

After executing the queries, run:

```sql
USE data_digger;
SHOW TABLES;
```

To view the records, run:

```sql
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_details;
```

## Project Structure

```text
SQL Data Digger/
│
├── data_digger.sql
├── output.txt
└── README.md
```

## Learning Objectives

By completing this project, you can learn:

* How to create and manage a MySQL database.
* How to create relational tables using SQL.
* How to define primary keys and foreign keys.
* How to insert records into database tables.
* How to retrieve records using `SELECT`.
* How to update existing records using `UPDATE`.
* How to delete records using `DELETE`.
* How to filter records using the `WHERE` clause.
* How to sort records using `ORDER BY`.
* How to filter values within a range using `BETWEEN`.
* How to use aggregate functions such as `SUM()`, `COUNT()`, `MAX()`, `MIN()`, and `AVG()`.
* How to group records using `GROUP BY`.
* How to limit query results using `LIMIT`.
* How to perform date calculations using `CURDATE()` and `INTERVAL`.
* How to create relationships between tables using foreign keys.
* How to maintain referential integrity in a relational database.
* How to execute SQL queries using MySQL Workbench.
* How to organize a database project using VS Code, Git, and GitHub.

## Author
  ***  GAURAV VERMA ***
