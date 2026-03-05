-- DATABASE HOMEWORK (SQL SERVER VERSION)
-- MARKET DATABESE
CREATE DATABASE MARKET;
GO
USE MARKET;
GO
CREATE TABLE Products (
    Id INT PRIMARY KEY,
    [Name] VARCHAR(100),
    Price DECIMAL(6, 2)
);
GO
ALTER TABLE Products
ADD BRAND VARCHAR(100);
GO
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (1,  'Laptop',              999.99, 'Dell');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (2,  'Smartphone',          499.99, 'Apple');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (3,  'Headphones',          199.99, 'Sony');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (4,  'Tablet',              299.99, 'Samsung');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (5,  'Smartwatch',          149.99, 'Garmin');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (6,  'Camera',              599.99, 'Canon');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (7,  'Printer',              89.99, 'HP');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (8,  'Monitor',             249.99, 'Dell');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (9,  'Keyboard',             49.99, 'Logitech');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (10, 'Mouse',                29.99, 'Razer');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (11, 'External Hard Drive',  79.99, 'Western Digital');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (12, 'Router',              129.99, 'Netgear');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (13, 'Smart TV',            799.99, 'LG');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (14, 'Gaming Console',      399.99, 'Microsoft');
INSERT INTO Products (Id, [Name], Price, Brand) VALUES (15, 'Bluetooth Speaker',    59.99, 'JBL');
SELECT * FROM Products;
GO
UPDATE Products
SET Price = 60
WHERE Id = 15;
GO
UPDATE Products
SET Brand = 'Samsung'
WHERE Id = 8;
GO
UPDATE Products
SET [Name] = 'Gaming Mouse', Price = 39.99
WHERE Id = 10;
SELECT * FROM Products;
GO
DELETE FROM Products
WHERE Id = 7;
DELETE FROM Products
WHERE Id = 12;
GO
SELECT * FROM Products;
GO
SELECT *
FROM Products
WHERE Price < (SELECT AVG(Price) FROM Products);
GO
SELECT *
FROM Products
WHERE Price > 10;
GO
SELECT CONCAT([Name], ' - ', Brand) AS ProductInfo
FROM Products
WHERE LEN(Brand) > 5;
GO
-- TASK 2
CREATE TABLE EMPLOYEES (
     Id       INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Fullname VARCHAR(255) NOT NULL,
    Age      INT          NOT NULL CHECK (Age > 0),
    Email    VARCHAR(255) NOT NULL UNIQUE,
    Salary   DECIMAL(8,2) NOT NULL CHECK (Salary BETWEEN 300 AND 2000)
);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Alice Johnson',  28, 'alice@email.com',   1500.00);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Bob Smith',      35, 'bob@email.com',     1200.50);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Carol White',    24, 'carol@email.com',    950.00);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('David Brown',    42, 'david@email.com',   1800.75);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Emma Davis',     31, 'emma@email.com',    1350.00);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Frank Miller',   29, 'frank@email.com',    750.00);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Grace Wilson',   38, 'grace@email.com',   1999.99);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Henry Moore',    26, 'henry@email.com',    500.00);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Isla Taylor',    33, 'isla@email.com',    1650.25);
INSERT INTO EMPLOYEES (Fullname, Age, Email, Salary) VALUES ('Jack Anderson',  45, 'jack@email.com',    1100.00);
SELECT * FROM EMPLOYEES;
SELECT Fullname, Salary FROM EMPLOYEES;
SELECT * FROM EMPLOYEES WHERE Salary > 1000;
SELECT * FROM EMPLOYEES ORDER BY Salary DESC;
SELECT AVG(Salary) AS AverageSalary FROM EMPLOYEES;
SELECT MAX(Salary) AS HighestSalary  FROM EMPLOYEES;
SELECT MIN(Salary) AS LowestSalary   FROM EMPLOYEES;
GO
UPDATE EMPLOYEES
SET Salary = 1750.00
WHERE Id = 1;
UPDATE EMPLOYEES
SET Age = 36, Email = 'bob.smith@email.com'
WHERE Id = 2;
GO
DELETE FROM EMPLOYEES
WHERE Id = 8;
SELECT * FROM EMPLOYEES;
GO