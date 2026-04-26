# E-Commerce Management System (SQL Project)

---

##  Project Description

The **E-Commerce Management System** is a relational database project developed using **MySQL**. It is designed to manage basic shop operations such as storing product data, handling transactions, and calculating total revenue.

This system focuses on financial tracking and demonstrates how sales data can be stored and analyzed using SQL.

---

## Overview

This project is based on a **relational database model**, where data is organized into tables and managed using SQL queries. The main purpose of the system is to track sales and calculate the **total revenue generated**.

The project demonstrates key database concepts such as:

* Database creation and table design
* Data insertion and management
* Use of SQL queries (SELECT, JOIN, SUM)
* Data analysis using aggregate functions

It highlights how raw transaction data can be converted into meaningful business insights, such as total earnings of the shop.

---

##  Objectives

* To design a simple shop database system
* To store and manage product and sales data
* To calculate total revenue using SQL
* To understand aggregate functions like `SUM()`
* To practice real-world database concepts

---

##  Technologies Used

* MySQL
* SQL (Structured Query Language)

---

##  Database Structure

###  Products Table

| Column Name | Description       |
| ----------- | ----------------- |
| product_id  | Unique product ID |
| name        | Product name      |
| price       | Product price     |

---

###  Sales / Orders Table

| Column Name | Description                  |
| ----------- | ---------------------------- |
| order_id    | Unique order ID              |
| product_id  | Linked product (Foreign Key) |
| quantity    | Quantity sold                |
| amount      | Total amount                 |

---

##  Relationships

* Each sale is linked to a product using **product_id**
* One product can have multiple sales
* Tables are connected using **foreign keys**

---

##  Key Features

* Store product information
* Record sales transactions
* Calculate total revenue
* Perform SQL queries for data analysis

---

## Sample SQL Queries

###  Get All Sales Data

```sql
SELECT * FROM sales;
```

###  Calculate Total Revenue

```sql
SELECT SUM(amount) AS total_revenue FROM sales;
```

---

##  Output Explanation

The system generates financial insights from the stored data using SQL queries.

### Output Includes:

* Total revenue generated from all sales
* Calculation of overall earnings using `SUM()` function
* Summary of transaction data

### Explanation:

The `SUM(amount)` query calculates the **total income of the shop** by adding all values in the amount column.

This output shows how SQL can be used for:

* Data analysis
* Financial tracking
* Business decision-making

---

<img width="806" height="172" alt="Ecommerce output" src="https://github.com/user-attachments/assets/e2489231-d032-4dfa-9880-8262ff474269" />




---
