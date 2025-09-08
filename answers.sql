Question 1 
-- Select employee details and join with offices table
-- INNER JOIN ensures only matching rows between employees and offices are returned
SELECT e.firstName, 
       e.lastName, 
       e.email, 
       e.officeCode
FROM employees e
INNER JOIN offices o
    ON e.officeCode = o.officeCode;

Question 2
-- Select product details and include productLine info
-- LEFT JOIN ensures all products are returned,
-- even if they don’t have a matching record in productlines
SELECT p.productName, 
       p.productVendor, 
       p.productLine
FROM products p
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;

Question 3 
-- Select order details with customer information
-- RIGHT JOIN ensures all orders are returned,
-- even if a customer record might be missing
-- LIMIT 10 is used to fetch only the first 10 rows
SELECT o.orderDate, 
       o.shippedDate, 
       o.status, 
       o.customerNumber
FROM customers c
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
LIMIT 10;
