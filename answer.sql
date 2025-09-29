-- ===============================================
-- Assignment: SQL JOINs
-- Database: salesDB
-- ===============================================

-- Select the salesDB database to work with
USE salesDB;

-- Question 1 🧑‍💼
-- Retrieve firstName, lastName, email, and officeCode of all employees
-- Using INNER JOIN to combine employees with offices on officeCode
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    e.officeCode
FROM 
    employees e
INNER JOIN 
    offices o
ON 
    e.officeCode = o.officeCode;

-- Question 2 🛍️
-- Retrieve productName, productVendor, and productLine from products
-- Using LEFT JOIN to include all products even if they don't have a matching productLine
SELECT 
    p.productName,
    p.productVendor,
    p.productLine
FROM 
    products p
LEFT JOIN 
    productlines pl
ON 
    p.productLine = pl.productLine;

-- Question 3 📦
-- Retrieve orderDate, shippedDate, status, and customerNumber for the first 10 orders
-- Using RIGHT JOIN to include all orders even if the customer info is missing
SELECT 
    o.orderDate,
    o.shippedDate,
    o.status,
    o.customerNumber
FROM 
    customers c
RIGHT JOIN 
    orders o
ON 
    c.customerNumber = o.customerNumber
LIMIT 10;
