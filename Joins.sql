-- Shreyansh Patel
-- CIS 530
-- SQL JOIN Questions Between Customers and Orders Tables

--------------------------------------------------------------
-- 1. Customers who have placed orders and their order details
--------------------------------------------------------------
SELECT C.*, O.*
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID;


--------------------------------------------------------------
-- 2. List all customers with their orders if they have any
--------------------------------------------------------------
SELECT C.*, O.*
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID;


--------------------------------------------------------------
-- 3. List all orders with customer details even if some orders have no customer
--------------------------------------------------------------
SELECT O.*, C.*
FROM dbo.Orders O
LEFT JOIN dbo.Customers C ON O.CustomerID = C.CustomerID;


--------------------------------------------------------------
-- 4. Customers who have not placed any orders
--------------------------------------------------------------
SELECT C.*
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE O.CustomerID IS NULL;


--------------------------------------------------------------
-- 5. List all customers and all orders even without matches
--------------------------------------------------------------
SELECT C.*, O.*
FROM dbo.Customers C
FULL OUTER JOIN dbo.Orders O ON C.CustomerID = O.CustomerID;


--------------------------------------------------------------
-- 6. How many orders each customer placed
--------------------------------------------------------------
SELECT C.CustomerID, C.Name, COUNT(O.OrderID) AS NumberOfOrders
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name;


--------------------------------------------------------------
-- 7. Orders placed by a specific customer (example: CustomerID = 2)
--------------------------------------------------------------
SELECT *
FROM dbo.Orders
WHERE CustomerID = 2;


--------------------------------------------------------------
-- 8. List all orders with customer info or indicate missing customer
--------------------------------------------------------------
SELECT O.*, C.*
FROM dbo.Orders O
LEFT JOIN dbo.Customers C ON O.CustomerID = C.CustomerID;


--------------------------------------------------------------
-- 9. Total value of orders for each customer including customers with no orders
--------------------------------------------------------------
SELECT C.CustomerID, C.Name, SUM(O.TotalAmount) AS TotalSpent
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name;


--------------------------------------------------------------
-- 10. Identify customers who placed multiple orders
--------------------------------------------------------------
SELECT C.CustomerID, C.Name, COUNT(O.OrderID) AS NumberOfOrders
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name
HAVING COUNT(O.OrderID) > 1;


--------------------------------------------------------------
-- 11. List all customers who placed an order on a specific date
-- Example date: '2023-10-10'
--------------------------------------------------------------
SELECT DISTINCT C.*
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE O.OrderDate = '2023-10-10';


--------------------------------------------------------------
-- 13. Orders with no matching customer record
--------------------------------------------------------------
SELECT O.*
FROM dbo.Orders O
LEFT JOIN dbo.Customers C ON O.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL;


--------------------------------------------------------------
-- 14. Customers who placed orders with amount greater than 100
--------------------------------------------------------------
SELECT DISTINCT C.*
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE O.TotalAmount > 100;


--------------------------------------------------------------
-- 16. Customers who have placed orders greater than a specific amount (example 150)
--------------------------------------------------------------
SELECT DISTINCT C.*
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE O.TotalAmount > 150;


--------------------------------------------------------------
-- 17. Order dates for customers who placed at least one order
--------------------------------------------------------------
SELECT C.CustomerID, C.Name, O.OrderDate
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID;


--------------------------------------------------------------
-- 18. Customers who have orders but missing or incomplete details
--------------------------------------------------------------
SELECT DISTINCT C.*
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE C.Email IS NULL
   OR C.PhoneNumber IS NULL
   OR C.Location IS NULL;


--------------------------------------------------------------
-- 19. Orders without a corresponding customer record
--------------------------------------------------------------
SELECT O.*
FROM dbo.Orders O
LEFT JOIN dbo.Customers C ON O.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL;


--------------------------------------------------------------
-- 20. List all customers and indicate whether or not they have placed orders
--------------------------------------------------------------
SELECT C.CustomerID, C.Name,
       CASE WHEN O.CustomerID IS NULL THEN 'No Orders'
            ELSE 'Has Orders'
       END AS OrderStatus
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name, O.CustomerID;
