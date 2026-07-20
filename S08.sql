-- ===========================================
-- Normalization Lab (Fresh Database)
-- ===========================================

DROP DATABASE IF EXISTS normalization_lab;

CREATE DATABASE normalization_lab;
USE normalization_lab;

-- ===========================================
-- Customers Table
-- ===========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Phone VARCHAR(15),
    Address VARCHAR(100)
);

-- ===========================================
-- Suppliers Table
-- ===========================================

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(50),
    SupplierPhone VARCHAR(15)
);

-- ===========================================
-- Products Table
-- ===========================================

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2),
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- ===========================================
-- Orders Table
-- ===========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ===========================================
-- OrderDetails Table
-- ===========================================

CREATE TABLE OrderDetails (
    OrderID INT,
    ProductID INT,
    Quantity INT,
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- ===========================================
-- Insert into Customers
-- ===========================================

INSERT INTO Customers VALUES
(1,'Rahul','9876543210','Delhi'),
(2,'Rohit','9876543211','Bihar'),
(3,'Rohan','9876543212','Lucknow'),
(4,'Aman','9876543213','Bhopal'),
(5,'Ritik','9876543214','Jaipur');

-- ===========================================
-- Insert into Suppliers
-- ===========================================

INSERT INTO Suppliers VALUES
(101,'ABC Supplier','9000000001'),
(102,'BCD Supplier','9000000002'),
(103,'EFG Supplier','9000000003'),
(104,'GHI Supplier','9000000004'),
(105,'XYZ Supplier','9000000005');

-- ===========================================
-- Insert into Products
-- ===========================================

INSERT INTO Products VALUES
(201,'Laptop','Electronics',65000,101),
(202,'Phone','Electronics',30000,101),
(203,'Charger','Gadget',1200,103),
(204,'Bag','Fashion',1800,104),
(205,'Cooker','Utensils',2500,105);

-- ===========================================
-- Insert into Orders
-- ===========================================

INSERT INTO Orders VALUES
(1001,1),
(1002,2),
(1003,3),
(1004,4),
(1005,5);

-- ===========================================
-- Insert into OrderDetails
-- ===========================================

INSERT INTO OrderDetails VALUES
(1001,201,1),
(1002,202,2),
(1003,203,3),
(1004,204,1),
(1005,205,2);

-- ===========================================
-- Display Tables
-- ===========================================

SELECT * FROM Customers;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;