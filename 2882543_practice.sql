-- Shreyansh Patel
-- CIS 530 SQL Practice Set

--------------------------------------------------------------
-- 1. Customers without a phone number
--------------------------------------------------------------
SELECT *
FROM dbo.Customers
WHERE PhoneNumber IS NULL;


--------------------------------------------------------------
-- 2. Customers who have not provided a phone number
--------------------------------------------------------------
SELECT *
FROM dbo.Customers
WHERE PhoneNumber IS NULL;


--------------------------------------------------------------
-- 3. Customers in India AND no phone number
--------------------------------------------------------------
SELECT *
FROM dbo.Customers
WHERE Location = 'India'
AND PhoneNumber IS NULL;


--------------------------------------------------------------
-- 4. Customers in India OR no phone number
--------------------------------------------------------------
SELECT *
FROM dbo.Customers
WHERE Location = 'India'
OR PhoneNumber IS NULL;


--------------------------------------------------------------
-- 5. Orders without TotalAmount (if allowed)
--------------------------------------------------------------
SELECT *
FROM dbo.Orders
WHERE TotalAmount IS NULL;


--------------------------------------------------------------
-- 6. Customers who placed orders with TotalAmount NULL
--------------------------------------------------------------
SELECT DISTINCT C.CustomerID, C.Name, C.Email
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE O.TotalAmount IS NULL;


--------------------------------------------------------------
-- 7. Orders with TotalAmount NULL
--------------------------------------------------------------
SELECT *
FROM dbo.Orders
WHERE TotalAmount IS NULL;


--------------------------------------------------------------
-- 8. Customers with specific email domain AND no phone number
--------------------------------------------------------------
SELECT *
FROM dbo.Customers
WHERE Email LIKE '%@example.com'
AND PhoneNumber IS NULL;


--------------------------------------------------------------
-- 9. Customers who made at least one order over 100
--------------------------------------------------------------
SELECT Name, Email
FROM dbo.Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM dbo.Orders
    WHERE TotalAmount > 100
);


--------------------------------------------------------------
-- 10. Customers who have never placed an order over 100
--------------------------------------------------------------
SELECT Name, Email
FROM dbo.Customers
WHERE CustomerID NOT IN (
    SELECT CustomerID
    FROM dbo.Orders
    WHERE TotalAmount > 100
);


--------------------------------------------------------------
-- 11. Customers whose total order amount is greater than average order amount
--------------------------------------------------------------
SELECT C.CustomerID, C.Name, C.Email
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name, C.Email
HAVING SUM(O.TotalAmount) >
       (SELECT AVG(TotalAmount) FROM dbo.Orders);


--------------------------------------------------------------
-- 12. Customers with orders greater than their own average
--------------------------------------------------------------
SELECT C.CustomerID, C.Name, C.Email, O.OrderID, O.TotalAmount
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
WHERE O.TotalAmount >
      (SELECT AVG(TotalAmount)
       FROM dbo.Orders O2
       WHERE O2.CustomerID = C.CustomerID);


--------------------------------------------------------------
-- 13. CTE: Customers with more than one order over 100
--------------------------------------------------------------
WITH HighOrders AS (
    SELECT CustomerID
    FROM dbo.Orders
    WHERE TotalAmount > 100
)
SELECT CustomerID
FROM HighOrders
GROUP BY CustomerID
HAVING COUNT(*) > 1;


----------------------------------------------------------------------------------------
-- 14. CTE: Customers with orders greater than average order value across all customers
----------------------------------------------------------------------------------------

WITH AvgValue AS (
    SELECT AVG(TotalAmount) AS AvgOrderValue
    FROM dbo.Orders
)
SELECT C.CustomerID, C.Name, C.Email
FROM dbo.Customers C
JOIN dbo.Orders O ON C.CustomerID = O.CustomerID
CROSS JOIN AvgValue A
WHERE O.TotalAmount > A.AvgOrderValue;


--------------------------------------------------------------
-- 15. View showing CustomerID, Name, and OrderID
--------------------------------------------------------------
CREATE VIEW CustomerOrdersView AS
SELECT C.CustomerID, C.Name, O.OrderID
FROM dbo.Customers C
LEFT JOIN dbo.Orders O ON C.CustomerID = O.CustomerID;
