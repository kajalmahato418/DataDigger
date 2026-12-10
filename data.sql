-- PROJECT- 1
SHOW DATABASES;
USE DataDigger;

-- 1. Customers Table 
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(30) NOT NULL UNIQUE,
    Address VARCHAR(30) NOT NULL
);

INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', 'Mumbai'),
('Rahul', 'rahul@gmail.com', 'Delhi'),
('Priya', 'priya08@gmail.com', 'Jamnagar'),
('Amit', 'amit44@gmail.com', 'Rajkot'),
('Kunal', 'kunal@gmail.com', 'Surat');

SELECT * FROM Customers;
UPDATE Customers SET Address = 'Ahmedabad' WHERE CustomerID = 2;
DELETE FROM Customers WHERE CustomerID = 5;
SELECT * FROM Customers WHERE Name = 'Alice';

-- 2. Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2026-12-01', 1500.00),
(1, '2026-12-05', 2500.00),
(2, '2026-11-20', 800.00),
(3, '2026-11-02', 3200.00),
(4, '2026-12-09', 1200.00);

SELECT * FROM Orders WHERE CustomerID = 1;
UPDATE Orders SET TotalAmount = 600 WHERE CustomerID = 2;
DELETE FROM Orders WHERE OrderID = 4;
SELECT * FROM Orders WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;
SELECT MAX(TotalAmount) AS Highest, MIN(TotalAmount) AS Lowest, AVG(TotalAmount) AS Average FROM Orders;

-- 3. Products Table
CREATE TABLE Products(
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(30) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);


INSERT INTO Products (ProductName, Price, Stock) VALUES
('Laptop', 45000.00, 10),
('Mobile', 15000.00, 20),
('Headphones', 1400.00, 50),
('Watch', 2500.00, 30),
('Shoes', 1200.00, 40),
('Mouse', 500.00, 0);

SELECT * FROM Products ORDER BY Price DESC;
UPDATE Products SET Price = 50000.00 WHERE ProductName = 'Laptop';
DELETE FROM Products WHERE Stock = 0;
SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;
SELECT MAX(Price) AS Expensive, MIN(Price) AS Cheapest FROM Products;

-- 4. OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 3, 1, 1500.00),
(1, 5, 1, 1200.00),
(2, 1, 1, 45000.00),
(3, 5, 2, 2400.00),
(5, 2, 1, 15000.00);

SELECT * FROM OrderDetails WHERE OrderID = 1;
SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;
SELECT ProductID, SUM(Quantity) AS TotalOrdered FROM OrderDetails GROUP BY ProductID ORDER BY TotalOrdered DESC LIMIT 3;
SELECT COUNT(*) AS TimeSold FROM OrderDetails WHERE ProductID = 5;