CREATE DATABASE assignmentDB;
USE assignmentDB;
CREATE TABLE payments (
    checkNumber VARCHAR(50),
    paymentDate DATE,
    amount DECIMAL(10,2)
);
INSERT INTO payments (checkNumber, paymentDate, amount) VALUES
('CHK001', '2025-08-01', 1500.00),
('CHK002', '2025-08-05', 2000.50),
('CHK003', '2025-08-10', 500.00);
SELECT checkNumber, paymentDate, amount
FROM payments;
CREATE TABLE orders (
    orderDate DATE,
    requiredDate DATE,
    status VARCHAR(50)
);
INSERT INTO orders (orderDate, requiredDate, status) VALUES
('2025-08-01', '2025-08-10', 'In Process'),
('2025-08-02', '2025-08-11', 'Shipped'),
('2025-08-03', '2025-08-12', 'In Process');
SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;
CREATE TABLE employees (
    employeeNumber INT,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    email VARCHAR(100),
    jobTitle VARCHAR(50)
);
INSERT INTO employees (employeeNumber, firstName, lastName, email, jobTitle) VALUES
(1001, 'John', 'Doe', 'john@example.com', 'Sales Rep'),
(1002, 'Jane', 'Smith', 'jane@example.com', 'Manager'),
(1003, 'Peter', 'Jones', 'peter@example.com', 'Sales Rep');
SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;
CREATE TABLE offices (
    officeCode INT,
    city VARCHAR(50),
    phone VARCHAR(50),
    addressLine1 VARCHAR(100),
    country VARCHAR(50)
);
INSERT INTO offices (officeCode, city, phone, addressLine1, country) VALUES
(1, 'Nairobi', '+254700000001', '123 Kenyatta Ave', 'Kenya'),
(2, 'Kampala', '+256700000002', '456 Uganda Rd', 'Uganda');
SELECT *
FROM offices;
CREATE TABLE products (
    productName VARCHAR(100),
    quantityInStock INT,
    buyPrice DECIMAL(10,2)
);
INSERT INTO products (productName, quantityInStock, buyPrice) VALUES
('Product A', 50, 10.00),
('Product B', 100, 15.00),
('Product C', 20, 8.00),
('Product D', 30, 12.00),
('Product E', 40, 5.00),
('Product F', 60, 20.00);
SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;
