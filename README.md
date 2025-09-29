# SQL JOINs Assignment – salesDB

## Overview
This assignment demonstrates how to retrieve and combine data from multiple related tables using **INNER JOIN**, **LEFT JOIN**, and **RIGHT JOIN** in MySQL. The queries focus on exploring relationships between tables such as employees, offices, products, product lines, customers, and orders.  

## Learning Objectives
- Understand and implement **INNER JOIN**, **LEFT JOIN**, and **RIGHT JOIN** in SQL.  
- Retrieve data from multiple related tables.  
- Explore table relationships in real-world database scenarios.  
- Practice SQL queries involving multiple tables and joins.  

## Prerequisites
- MySQL Server installed (or MySQL Workbench).  
- Basic understanding of SQL and database concepts.  
- A code editor (e.g., Visual Studio Code).  

## Database
- **Database name:** `salesDB`  
- **Tables used:** `employees`, `offices`, `products`, `productlines`, `customers`, `orders`.  

## Assignment Tasks

### Question 1 🧑‍💼
**Task:** Retrieve `firstName`, `lastName`, `email`, and `officeCode` of all employees.  
**Join Used:** `INNER JOIN` with `offices` table using `officeCode`.  
**Purpose:** Retrieve employees who are assigned to a valid office.  

```sql
SELECT e.firstName, e.lastName, e.email, e.officeCode
FROM employees e
INNER JOIN offices o
ON e.officeCode = o.officeCode;
