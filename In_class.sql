-- Create DB
IF DB_ID('CLASS1') IS NULL
BEGIN
  CREATE DATABASE CLASS1;
END;
GO

USE CLASS1;
GO

-- Reset tables safely
IF OBJECT_ID('dbo.Orders','U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Customers','U') IS NOT NULL DROP TABLE dbo.Customers;
GO

-- Customers
CREATE TABLE dbo.Customers (
  CustomerId INT NOT NULL PRIMARY KEY,
  Name       VARCHAR(255) NOT NULL,
  Location   VARCHAR(255) NOT NULL,
  Email      VARCHAR(255) NOT NULL
);
GO

-- Q1: Adding FOREIGN KEY constraint
-- Create the Orders table with a FOREIGN KEY constraint on the CustomerID column
-- referencing the CustomerId in the Customers table.
-- This ensures that no order can exist without a valid customer.
--
-- Q1a: Yes, this enforces referential integrity.
-- The FOREIGN KEY ensures every Order must reference an existing Customer.
-- It prevents deleting a Customer who has related Orders (ON DELETE NO ACTION)
-- and automatically updates related Orders if the CustomerId changes (ON UPDATE CASCADE).
CREATE TABLE dbo.Orders (
  OrderID     INT NOT NULL PRIMARY KEY,
  CustomerID  INT NOT NULL,
  OrderDate   DATE NOT NULL,
  TotalAmount DECIMAL(10,2) NOT NULL,
  CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES dbo.Customers(CustomerId)
    ON DELETE NO ACTION
    ON UPDATE CASCADE
);
GO

-- Seed data
INSERT INTO dbo.Customers (CustomerId, Name, Location, Email) VALUES
 (1,'Orlando','Australia','new_orlando@exampleemail.com'),
 (2,'Keith','India','keith0@adventureworks.com'),
 (3,'Donna','Germany','donna0@adventureworks.com'),
 (4,'Janet','United States','janet1@adventureworks.com'),
 (5,'Sophia','France','sophia@example.com'),
 (6,'Liam','Canada','liam@example.com'),
 (7,'Emma','United Kingdom','emma@example.com'),
 (8,'Noah','Brazil','noah@example.com'),
 (9,'Olivia','Japan','olivia@example.com'),
 (10,'William','Mexico','william@example.com');

INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
 (101,1,'2023-10-01',150.00),
 (102,1,'2023-10-02',75.50),
 (103,2,'2023-10-03',200.00),
 (104,3,'2023-10-04',85.25),
 (108,7,'2023-10-08',150.00),
 (109,8,'2023-10-09',200.50),
 (110,9,'2023-10-10',100.25),
 (111,10,'2023-10-11',75.00),
 (112,1,'2023-10-12',90.75),
 (113,2,'2023-10-13',180.00),
 (114,1,'2023-10-14',95.00),
 (115,2,'2023-10-15',150.75),
 (116,3,'2023-10-16',120.50);
GO

-- (Q2) Run this single statement by itself to show FK error (expect failure):
-- INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, TotalAmount)
-- VALUES (117,127,'2023-10-01',150.00);

-- Q3
UPDATE dbo.Customers SET Email = 'liam_new@example.com' WHERE CustomerId = 6;

-- Q4
SELECT * FROM dbo.Customers ORDER BY Location ASC;

-- Q5
SELECT * FROM dbo.Orders ORDER BY TotalAmount ASC;

-- Q6
SELECT CustomerID, COUNT(*) AS NumberOfOrders FROM dbo.Orders GROUP BY CustomerID;

-- Q7
SELECT * FROM dbo.Customers WHERE Name LIKE 'O%';

-- Q8
SELECT * FROM dbo.Customers WHERE Location LIKE '%United%';

-- Q9
UPDATE dbo.Orders SET TotalAmount = TotalAmount * 1.20 WHERE CustomerID = 1;

-- Q10
SELECT * FROM dbo.Orders
WHERE TotalAmount BETWEEN 150 AND 200
ORDER BY OrderDate DESC;

-- Q11
ALTER TABLE dbo.Customers ADD PhoneNumber VARCHAR(15);

-- Q12
UPDATE dbo.Customers SET PhoneNumber = '+91-9876543210' WHERE CustomerId = 2;

-- Q13
SELECT * FROM dbo.Orders
WHERE OrderDate BETWEEN '2023-10-01' AND '2023-10-31'
ORDER BY OrderID DESC;

-- Q14
ALTER TABLE dbo.Customers ADD CONSTRAINT uc_email UNIQUE (Email);

-- Q15
SELECT * FROM dbo.Customers WHERE Location IN ('India','Canada','Brazil');

-- Q16
SELECT DISTINCT Location FROM dbo.Customers;

-- Q17
SELECT COUNT(*) AS TotalOrders FROM dbo.Orders WHERE CustomerID = 1;

-- Q18
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent
FROM dbo.Orders GROUP BY CustomerID;

-- Q19
SELECT CustomerID, COUNT(*) AS NumberOfOrders
FROM dbo.Orders
GROUP BY CustomerID
HAVING COUNT(*) > 2;
