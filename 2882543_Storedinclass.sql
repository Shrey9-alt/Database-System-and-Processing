/* ================================================
   TABLE CREATION (Optional, for reference/testing)
   ================================================ */

/*
CREATE TABLE Customer (
    CustomerId INT PRIMARY KEY,
    Name VARCHAR(100),
    Location VARCHAR(100),
    Email VARCHAR(100)
);

INSERT INTO Customer (CustomerId, Name, Location, Email) VALUES 
(1, 'Orlando', 'Australia', 'new_orlando@example-email.com'),
(2, 'Keith', 'India', 'keith0@adventure-works.com'),
(3, 'Donna', 'Germany', 'donna0@adventure-works.com'),
(4, 'Janet', 'United States', 'janet1@adventure-works.com');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerId)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES 
(101, 1, '2023-10-01', 150.00),
(102, 1, '2023-10-02', 75.50),
(103, 2, '2023-10-03', 200.00),
(104, 3, '2023-10-04', 85.25);
*/




/* ================================================
   1. GetCustomerOrders
   ================================================ */
CREATE PROCEDURE GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT OrderID, OrderDate, TotalAmount
    FROM Orders
    WHERE CustomerID = @CustomerID;
END;
GO




/* ================================================
   2. GetOrdersTotalByCustomer
   ================================================ */
CREATE PROCEDURE GetOrdersTotalByCustomer
    @CustomerID INT
AS
BEGIN
    SELECT SUM(TotalAmount) AS TotalSpent
    FROM Orders
    WHERE CustomerID = @CustomerID;
END;
GO




/* ================================================
   3. GetOrdersByDateRange
   ================================================ */
CREATE PROCEDURE GetOrdersByDateRange
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT OrderID, OrderDate, TotalAmount
    FROM Orders
    WHERE OrderDate BETWEEN @StartDate AND @EndDate;
END;
GO




/* ================================================
   4. UpdateCustomerLocation
   ================================================ */
CREATE PROCEDURE UpdateCustomerLocation
    @CustomerID INT,
    @NewLocation VARCHAR(100)
AS
BEGIN
    UPDATE Customer
    SET Location = @NewLocation
    WHERE CustomerId = @CustomerID;
END;
GO




/* ================================================
   5. GetCustomerDetailsByOrderID
   ================================================ */
CREATE PROCEDURE GetCustomerDetailsByOrderID
    @OrderID INT
AS
BEGIN
    SELECT C.CustomerId, C.Name, C.Location, C.Email
    FROM Customer C
    JOIN Orders O ON C.CustomerId = O.CustomerID
    WHERE O.OrderID = @OrderID;
END;
GO




/* ================================================
   6. GetAllOrdersWithCustomerInfo
   ================================================ */
CREATE PROCEDURE GetAllOrdersWithCustomerInfo
AS
BEGIN
    SELECT 
        O.OrderID,
        O.OrderDate,
        O.TotalAmount,
        C.Name,
        C.Location
    FROM Orders O
    JOIN Customer C ON O.CustomerID = C.CustomerId;
END;
GO




/* ================================================
   7. GetCustomerOrderDetailsUsingCursor
   ================================================ */
CREATE PROCEDURE GetCustomerOrderDetailsUsingCursor
    @CustomerID INT
AS
BEGIN
    DECLARE @OrderID INT,
            @OrderDate DATE,
            @TotalAmount DECIMAL(10, 2);

    DECLARE order_cursor CURSOR FOR
        SELECT OrderID, OrderDate, TotalAmount
        FROM Orders
        WHERE CustomerID = @CustomerID;

    OPEN order_cursor;

    FETCH NEXT FROM order_cursor INTO @OrderID, @OrderDate, @TotalAmount;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        PRINT 'OrderID: ' + CAST(@OrderID AS VARCHAR(20)) +
              ', OrderDate: ' + CAST(@OrderDate AS VARCHAR(20)) +
              ', TotalAmount: ' + CAST(@TotalAmount AS VARCHAR(20));

        FETCH NEXT FROM order_cursor INTO @OrderID, @OrderDate, @TotalAmount;
    END;

    CLOSE order_cursor;
    DEALLOCATE order_cursor;
END;
GO



/* ================================================
   EXECUTION TEST 
   ================================================ */
-- EXEC GetCustomerOrderDetailsUsingCursor @CustomerID = 1;
