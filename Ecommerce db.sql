-- 1️⃣ Create Database
CREATE DATABASE Ecommerce_SQL_Database;
USE Ecommerce_SQL_Database;

-- 2️⃣ Create Tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 3️⃣ Insert Sample Data
INSERT INTO Customers (CustomerName, Email, Country) VALUES
('John Doe', 'john@example.com', 'USA'),
('Jane Smith', 'jane@example.com', 'Canada'),
('Amit Kumar', 'amit@example.com', 'India'),
('Maria Lopez', 'maria@example.com', 'USA');

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-08-01', 500.00),
(2, '2025-08-02', 300.00),
(3, '2025-08-03', 700.00),
(1, '2025-08-04', 200.00),
(4, '2025-08-05', 450.00);

INSERT INTO Products (ProductName, Category, Price) VALUES
('Laptop', 'Electronics', 800.00),
('Phone', 'Electronics', 500.00),
('Desk', 'Furniture', 150.00),
('Chair', 'Furniture', 100.00);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 1, 1),
(3, 4, 4),
(4, 2, 1),
(5, 3, 3);

-- 4️⃣ Queries from Task

-- a) SELECT, WHERE, ORDER BY, GROUP BY
SELECT * FROM Orders
WHERE TotalAmount > 300
ORDER BY TotalAmount DESC;

SELECT Country, SUM(TotalAmount) AS TotalSales
FROM Customers
JOIN Orders ON Customers.CustomerID = Orders.CustomerID
GROUP BY Country;

-- b) JOINS (INNER, LEFT, RIGHT)
-- Inner Join
SELECT Orders.OrderID, Customers.CustomerName, Orders.TotalAmount
FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

-- Left Join
SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- Right Join
SELECT Orders.OrderID, Customers.CustomerName
FROM Orders
RIGHT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

-- c) Subqueries
SELECT CustomerName, TotalAmount
FROM Customers
JOIN Orders ON Customers.CustomerID = Orders.CustomerID
WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);

-- d) Aggregate Functions
SELECT AVG(TotalAmount) AS AvgOrderValue FROM Orders;
SELECT SUM(TotalAmount) AS TotalRevenue FROM Orders;

-- e) Create Views
CREATE VIEW SalesByProduct AS
SELECT Products.ProductName, SUM(OrderDetails.Quantity) AS TotalQty, SUM(OrderDetails.Quantity * Products.Price) AS TotalRevenue
FROM OrderDetails
JOIN Products ON OrderDetails.ProductID = Products.ProductID
GROUP BY Products.ProductName;

-- f) Optimize with Indexes
CREATE INDEX idx_customer_country ON Customers(Country);
CREATE INDEX idx_orders_totalamount ON Orders(TotalAmount);

-- View the created view
SELECT * FROM SalesByProduct;
