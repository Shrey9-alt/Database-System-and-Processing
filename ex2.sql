-- Shreyansh Patel
-- CIS 530 SQL exercise 2

--------------------------------------------------------------
-- 1. CTE to calculate the total amount spent by each customer
--------------------------------------------------------------
WITH TotalSpent AS (
    SELECT CustomerID, SUM(TotalAmount) AS TotalAmountSpent
    FROM dbo.Orders
    GROUP BY CustomerID
)
SELECT *
FROM TotalSpent;


-----------------------------------------------------------------------
-- 2. CTE to filter orders where the total amount is greater than 150
----------------------------------------------------------------------
WITH HighValueOrders AS (
    SELECT *
    FROM dbo.Orders
    WHERE TotalAmount > 150
)
SELECT *
FROM HighValueOrders;


------------------------------------------------------------------
-- 3. CTE to find customers who made more than one order over 100
------------------------------------------------------------------
WITH OrdersAbove100 AS (
    SELECT CustomerID
    FROM dbo.Orders
    WHERE TotalAmount > 100
)
SELECT CustomerID
FROM OrdersAbove100
GROUP BY CustomerID
HAVING COUNT(*) > 1;


----------------------------------------------------------------------------------
-- 4. CTE to find orders greater than the average order value across all customers
----------------------------------------------------------------------------------
WITH AvgOrder AS (
    SELECT AVG(TotalAmount) AS AvgValue
    FROM dbo.Orders
)
SELECT C.CustomerID, C.Name, O.OrderID, O.TotalAmount
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
CROSS JOIN AvgOrder A
WHERE O.TotalAmount > A.AvgValue;


--------------------------------------------------------------
-- 5. View showing CustomerID, Name, and OrderID
--------------------------------------------------------------
CREATE VIEW CustomerOrderView AS
SELECT C.CustomerID, C.Name, O.OrderID
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID;


--------------------------------------------------------------
-- 6. View that shows the total amount spent by each customer
--------------------------------------------------------------
CREATE VIEW TotalSpentView AS
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent
FROM dbo.Orders
GROUP BY CustomerID;


--------------------------------------------------------------
-- 7. View listing all orders placed on a specific date
--------------------------------------------------------------
CREATE VIEW OrdersOnSpecificDate AS
SELECT *
FROM dbo.Orders
WHERE OrderDate = '2023-10-10';


----------------------------------------------------------------------------
-- 8. View showing the maximum amount spent by a customer in a single order
----------------------------------------------------------------------------
CREATE VIEW MaxOrderAmountView AS
SELECT CustomerID, MAX(TotalAmount) AS MaxOrderAmount
FROM dbo.Orders
GROUP BY CustomerID;


-------------------------------------------------------------------
-- 9. View that shows the number of orders each customer has placed
-------------------------------------------------------------------
CREATE VIEW OrderCountView AS
SELECT CustomerID, COUNT(*) AS NumberOfOrders
FROM dbo.Orders
GROUP BY CustomerID;


------------------------------------------------------------------
-- 10. View listing all orders with total amount greater than 200
------------------------------------------------------------------
CREATE VIEW OrdersAbove200 AS
SELECT *
FROM dbo.Orders
WHERE TotalAmount > 200;


----------------------------------------------------------------------
-- 11. View showing customers who placed more than one order over 100
----------------------------------------------------------------------
CREATE VIEW CustomersMultiple100Orders AS
SELECT CustomerID
FROM dbo.Orders
WHERE TotalAmount > 100
GROUP BY CustomerID
HAVING COUNT(*) > 1;


--------------------------------------------------------------------------------
-- 12. View showing customers with orders greater than the average order amount
--------------------------------------------------------------------------------
CREATE VIEW OrdersAboveAverage AS
WITH AvgOrder AS (
    SELECT AVG(TotalAmount) AS AvgValue
    FROM dbo.Orders
)
SELECT C.CustomerID, C.Name, O.OrderID, O.TotalAmount
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
CROSS JOIN AvgOrder A
WHERE O.TotalAmount > A.AvgValue;
