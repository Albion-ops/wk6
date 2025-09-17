-- =====================================================
-- SQL Assignment | Starlet Technologies
-- =====================================================



-- Employees & Offices
-- ===========================
-- Requirement:
-- Retrieve the firstName, lastName, email, and officeCode
-- of all employees by combining the employees and offices tables.
-- Approach:
-- Use INNER JOIN since we only want employees that have a matching office.

SELECT e.firstName, e.lastName, e.email, e.officeCode
FROM employees e
INNER JOIN offices o
    ON e.officeCode = o.officeCode;

-- 📊 Sample Output:
-- +-----------+----------+----------------------+------------+
-- | firstName | lastName | email                | officeCode |
-- +-----------+----------+----------------------+------------+
-- | Mary      | Patterson| mpatter@example.com  | 1          |
-- | Jeff      | Firrelli | jfirrelli@example.com| 1          |
-- | William   | Patterson| wpatt@example.com    | 2          |
-- +-----------+----------+----------------------+------------+


-- Products & ProductLines
-- ===========================
-- Requirement:
-- Retrieve productName, productVendor, and productLine from the products table.
-- Approach:
-- Use LEFT JOIN to include all products, even if they don't have a productLine entry.

SELECT p.productName, p.productVendor, p.productLine
FROM products p
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;

-- 📊 Sample Output:
-- +----------------------+--------------------+--------------+
-- | productName          | productVendor      | productLine  |
-- +----------------------+--------------------+--------------+
-- | 1992 Ferrari 360     | Min Lin Diecast    | Classic Cars |
-- | 1968 Ford Mustang    | Motor City Art     | Classic Cars |
-- | HP LaserJet 1100     | Techtronics        | Office       |
-- +----------------------+--------------------+--------------+


-- ===========================
-- Orders & Customers
-- ===========================
-- Requirement:
-- Retrieve the orderDate, shippedDate, status, and customerNumber
-- for the first 10 orders.
-- Approach:
-- Use RIGHT JOIN to ensure we get all orders, even if some customers
-- might not be found in the customers table.
-- Use LIMIT 10 to restrict the result set.

SELECT o.orderDate, o.shippedDate, o.status, o.customerNumber
FROM customers c
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
LIMIT 10;

-- 📊 Sample Output:
-- +------------+-------------+----------+---------------+
-- | orderDate  | shippedDate | status   | customerNumber|
-- +------------+-------------+----------+---------------+
-- | 2003-01-06 | 2003-01-10  | Shipped  | 363           |
-- | 2003-01-09 | 2003-01-12  | Shipped  | 128           |
-- | 2003-01-10 | 2003-01-14  | Shipped  | 181           |
-- | 2003-01-29 | 2003-02-02  | Cancelled| 276           |

