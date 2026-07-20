-- ===========================================
-- CREATE DATABASE
-- ===========================================

DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- ===========================================
-- CUSTOMERS TABLE
-- ===========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    City VARCHAR(50)
);

-- ===========================================
-- SUPPLIERS TABLE
-- ===========================================

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15)
);

-- ===========================================
-- PRODUCTS TABLE
-- ===========================================

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- ===========================================
-- ORDERS TABLE
-- ===========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ===========================================
-- ORDER DETAILS TABLE
-- Composite Primary Key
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
-- INSERT INTO CUSTOMERS
-- ===========================================

INSERT INTO Customers VALUES
(101,'Amit Sharma','9876543210','Delhi'),
(102,'Priya Singh','9876543211','Mumbai'),
(103,'Rahul Verma','9876543212','Delhi'),
(104,'Sneha Gupta','9876543213','Pune'),
(105,'Arjun Mehta','9876543214','Bangalore'),
(106,'Neha Kapoor','9876543215','Delhi'),
(107,'Rohan Das','9876543216','Kolkata'),
(108,'Simran Kaur','9876543217','Chandigarh'),
(109,'Anjali Roy','9876543218','Mumbai'),
(110,'Vikas Yadav','9876543219','Lucknow'),
(111,'Karan Malhotra','9876543220','Delhi'),
(112,'Pooja Jain','9876543221','Jaipur'),
(113,'Harsh Kumar','9876543222','Delhi'),
(114,'Nikita Sharma','9876543223','Mumbai');

-- ===========================================
-- INSERT INTO SUPPLIERS
-- ===========================================

INSERT INTO Suppliers VALUES
(1,'TechWorld','9991111111'),
(2,'HomeEssentials','9991111112'),
(3,'FashionHub','9991111113'),
(4,'FreshFoods','9991111114'),
(5,'OfficeMart','9991111115'),
(6,'Global Suppliers','9991111116'),
(7,'Future Electronics','9991111117'),
(8,'Dream Traders','9991111118');

-- ===========================================
-- INSERT INTO PRODUCTS
-- ===========================================

INSERT INTO Products VALUES
(201,'Laptop','Electronics',55000,1),
(202,'Mouse','Electronics',800,1),
(203,'Keyboard','Electronics',1500,1),
(204,'Office Chair','Furniture',6500,2),
(205,'Dining Table','Furniture',12000,2),
(206,'T-Shirt','Clothing',700,3),
(207,'Jeans','Clothing',1500,3),
(208,'Rice Bag','Groceries',1800,4),
(209,'Cooking Oil','Groceries',1800,4),
(210,'Notebook','Stationery',120,5),
(211,'Printer','Electronics',12000,5),
(212,'Monitor','Electronics',15000,7),
(213,'Headphones','Electronics',2500,7),
(214,'Bookshelf','Furniture',6500,2),
(215,'Pen Drive','Electronics',800,1);

-- ===========================================
-- INSERT INTO ORDERS
-- ===========================================

INSERT INTO Orders VALUES
(1001,101),
(1002,102),
(1003,101),
(1004,103),
(1005,104),
(1006,105),
(1007,106),
(1008,107),
(1009,108),
(1010,109),
(1011,105),
(1012,110);

-- ===========================================
-- INSERT INTO ORDER DETAILS
-- ===========================================

INSERT INTO OrderDetails VALUES
(1001,201,1),
(1001,202,2),

(1002,203,1),
(1002,206,3),

(1003,204,1),
(1003,203,5),

(1004,205,1),
(1004,207,2),

(1005,208,4),
(1005,209,3),

(1006,201,1),
(1006,213,2),

(1007,202,4),
(1007,211,1),

(1008,203,2),

(1009,212,1),
(1009,206,2),

(1010,207,3),
(1010,208,2),

(1011,201,1),
(1011,205,1),

(1012,202,3),
(1012,209,4);

-- ===========================================
-- VERIFY DATA
-- ===========================================

SELECT * FROM Customers;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;

-- Supplier of every product
select p.ProductName , s.SupplierName
from Products as p
left join Suppliers as s
on p.SupplierID = s.SupplierID;

-- complete order report
select o.OrderID , c.*,d.Quantity,p.*
from Orders as o
left join Customers as c
on o.CustomerID = c.CustomerID
left join OrderDetails as d
on o.OrderID = d.OrderID
left join Products as p
on d.ProductID = p.ProductID
;

-- All Customer who has order or not
select c.*,o.OrderID
from Customers as c
left join Orders as o
on c.CustomerID = o.CustomerID;



-- q1 every customer name along with order id
select c.CustomerName , O.OrderID
from Customers as c
left join Orders as o
on c.CustomerID = o.CustomerID;


-- q2 display product name, price and supplier name for every product
select p.ProductName ,p.Price,s.SupplierName
from  Products as p
left join Suppliers as s
on p.SupplierID = s.SupplierID;


-- q3 product belong to electronics category along with supplier name
select p.Category,s.SupplierName
from Products as p
left join Supplier as s
on p.SupplierID = s.SupplierID;


-- q4 customer name who has order arrange the result alphabetically
select c.CustomerName
from Customers as c
inner join Orders as o
on c.CustomerID = o.CustomerID
order by CustomerName asc;


-- q5 Supplier with product supplied by them sort by supplier name
select s.SupplierName,p.*
from Suppliers as s
inner join Products as p
on s.SupplierID = p.SupplierID
order by Suppliername asc;

-- q6 orderid, product name,quantity and price for every purchased product
select o.OrderID, p.Productname, d.Quantity, p.Price
from Orders as o
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID;


-- q7 display customer name, product name and quantity purchased
select c.CustomerName,p.ProductName,d.Quantity
from Customers as c
inner join  Orders as o
on c.CustomerID=o.CustomerID
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID;

-- q8 find all product 

-- q9 display customer whose name start with A along with orders they placed
select c.CustomerName,o.OrderID
from Customers as c
inner join  Orders as o
on c.CustomerID=o.CustomerID
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
where CustomerName like "A%";

-- q10 show all products supplied by suppliers whose name contain the word Tech
select s.SupplierName,p.ProductName
from Customers as c
inner join  Orders as o
on c.CustomerID=o.CustomerID
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
inner join Suppliers as s
on p.SupplierID=s.SupplierID
where SupplierName like "%Tech%";

-- q11 find products costing between 500 and 3000 along with supplier names, sort by price decending
select s.SupplierName,p.ProductName,p.Price
from Customers as c
inner join  Orders as o
on c.CustomerID=o.CustomerID
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
inner join Suppliers as s
on p.SupplierID=s.SupplierID
where Price between 500 and 3000
order by Price desc;


-- q12 display customer lining in delhi along with their order id
select c.CustomerName,o.OrderID
from Customers as c
inner join  Orders as o
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
inner join Suppliers as s
on p.SupplierID=s.SupplierID
where City="Delhi";

-- q13 show all purchased products whose quantity is greater than 5, display product name and quantity
select p.ProductName, count(d.Quantity)
from Customers as c
inner join  Orders as o
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
inner join Suppliers as s
on p.SupplierID=s.SupplierID
where count(Quantity)>5;

-- q14 find all supplier products in either Electronics or Furniture category
select s.SupplierName
from Customers as c
inner join  Orders as o
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
inner join Suppliers as s
on p.SupplierID=s.SupplierID
where Category in ("Electronics","Furniture");

-- q15 display all customers except those living in Mumbai,along with the orders ther placed
select c.CustomerName,o.OrderID
from Customers as c
inner join  Orders as o
inner join OrderDetails as d
on o.OrderID = d.OrderID
inner join Products as p
on d.ProductID  = p.ProductID
inner join Suppliers as s
on p.SupplierID=s.SupplierID
where City not in ("Mumbai");



-- level 5 
-- q28 top 5 most expensive purchased product along with customerName,supplierName,quantity purchased and price

SELECT c.CustomerName,p.ProductName,s.SupplierName,d.Quantity,p.Price
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails d
ON o.OrderID = d.OrderID
INNER JOIN Products p
ON d.ProductID = p.ProductID
INNER JOIN Suppliers s
ON p.SupplierID = s.SupplierID
ORDER BY p.Price DESC
LIMIT 5;

-- q29 customer who purchased the highest total quantity of products, display customer name and total quantity
SELECT c.CustomerName, SUM(d.Quantity) AS TotalQuantity
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails d
ON o.OrderID = d.OrderID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalQuantity DESC
LIMIT 1;



-- product whose price is  greater than the average

select ProductName , Price from Products where Price > (select avg(Price) from Products);


-- Most expensive product
select ProductName,Price from Products where Price = (select max(Price) from Products);

-- Customer who placed order 
SELECT CustomerName FROM Customers WHERE CustomerID IN (SELECT CustomerID FROM Orders);

-- product never ordered
SELECT ProductName FROM Products WHERE ProductID NOT IN (SELECT ProductID FROM OrderDetails);

-- products supplied by supplier from delhi

-- supplier supplying products above average price
SELECT DISTINCT SupplierName
FROM Suppliers
WHERE SupplierID IN (
    SELECT SupplierID
    FROM Products
    WHERE Price > (
        SELECT AVG(Price)
        FROM Products
    )
);

-- latest order
SELECT *
FROM Orders
WHERE OrderID = (
    SELECT MAX(OrderID)
    FROM Orders
);

-- customers whose ordered expensive products
SELECT DISTINCT CustomerName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE OrderID IN (
        SELECT OrderID
        FROM OrderDetails
        WHERE ProductID IN (
            SELECT ProductID
            FROM Products
            WHERE Price >
            (
                SELECT AVG(Price)
                FROM Products
            )
        )
    )
);

-- supplier whose products where never ordered
SELECT SupplierName
FROM Suppliers
WHERE SupplierID IN (
    SELECT SupplierID
    FROM Products
    WHERE ProductID NOT IN (
        SELECT ProductID
        FROM OrderDetails
    )
);

-- find second higest priced product
SELECT ProductName, Price
FROM Products
WHERE Price = (
    SELECT MAX(Price)
    FROM Products
    WHERE Price <
    (
        SELECT MAX(Price)
        FROM Products
    )
);

-- find products costing more than every stationary product 
SELECT ProductName, Price
FROM Products
WHERE Price >
(
    SELECT MAX(Price)
    FROM Products
    WHERE Category='Stationery'
);