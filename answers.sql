-- Question 1: INNER JOIN employees and offices
SELECT
    e.firstName,
    e.lastName,
    e.email,
    e.officeCode
FROM
    employees e
INNER JOIN
    offices o ON e.officeCode = o.officeCode; -- Semicolon separates Question 1 from Question 2

-- Question 2: LEFT JOIN products and productlines
SELECT
    p.productName,
    p.productVendor,
    p.productLine
FROM
    products p
LEFT JOIN
    productlines pl ON p.productLine = pl.productLine; -- Semicolon separates Question 2 from Question 3

-- Question 3: RIGHT JOIN customers and orders, LIMIT 10
SELECT
    o.orderDate,
    o.shippedDate,
    o.status,
    o.customerNumber
FROM
    customers c
RIGHT JOIN
    orders o ON c.customerNumber = o.customerNumber
ORDER BY
    o.orderDate
LIMIT 10; 
