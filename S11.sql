USE ecommerce_db;

-- 1 display all customer name in uppercase
select UPPER(CustomerName) from Customers; 

-- 2 display all customer name in lowercase
select lower(CustomerName) from Customers;

-- 3 find the length of every customer name
select CustomerName,length(CustomerName) from Customers;

-- 4 display customer name along with city in one column
select concat(CustomerName," ",city) from Customers;

-- 5 show first four character of every customer name
select substring(CustomerName,1,4) from Customers;

-- 6 replace letter a with * in customer name
select replace(CustomerName,"a","*") from Customers;

-- 7 remove spaces from the text: '    Database systems    '
select trim("       Database System       ");

-- 8 display customer name in uppercase and city in lowercase
select concat(upper(CustomerName)," ",lower(City)) as Address from Customers;

-- 9 display first three letters of every products
select substring(ProductName,1,3) from Products;

-- 10 find products having names longer than 8 character
select ProductName from Products where length(ProductName) >8;

-- 11 display customerName (CITY)
select concat(CustomerName," (",city,")") from Customers;

-- 12 replace spaces in product names with '_'
select replace(ProductName," ","_") from Products;
  
-- 13 display total number of characters in city names
select City,length(City) from Customers;

-- 14 display customer initials using substring() 
SELECT CustomerName,
CONCAT(
SUBSTRING(CustomerName,1,1),
SUBSTRING(CustomerName,
LOCATE(' ',CustomerName)+1,1)
) AS Initials
FROM Customers;

-- 15 create output:  Rahul purchased laptop
SELECT CONCAT(c.CustomerName,' purchased ',p.ProductName) AS Output
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID;

-- 16 display only first five letter of product name
select substring(ProductName,1,5) from Products;

-- 17 display product name in uppercase
select upper(ProductName) from Products;

-- 18 display supplier name with total charater count
select SupplierName,length(SupplierName) as TotalCharacters from Suppliers;

-- 19 display customer name after removing unnecessary spaces
select trim(CustomerName) from Customers;

-- 20 create formatted output: CUSTOMER_NAME - CITY
select concat(upper(CustomerName),' - ',upper(City)) as Customer_Details from Customers;



-- level 2
-- 1 find total amount spent by each customer
SELECT c.CustomerName,
       SUM(od.Quantity * p.Price) AS TotalAmount
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName;

-- 2 display customers who have placed more than two order
SELECT c.CustomerName,
       COUNT(o.OrderID) AS TotalOrders
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(o.OrderID) > 2;

-- 3 find the average price of products supplied by each supplier 
SELECT s.SupplierName,
       AVG(p.Price) AS AveragePrice
FROM Suppliers s
JOIN Products p
ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID, s.SupplierName;

-- 4 display the top five most expensive product
SELECT ProductName,
       Price
FROM Products
ORDER BY Price DESC
LIMIT 5;

-- 5 find products that have never been order
SELECT ProductName
FROM Products
WHERE ProductID NOT IN
(
    SELECT ProductID
    FROM OrderDetails
);

-- 6 display supplier name along with the number of products they supply
SELECT s.SupplierName,
       COUNT(p.ProductID) AS TotalProducts
FROM Suppliers s
JOIN Products p
ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID, s.SupplierName;

-- 7 find customers who puechased products from more than one supplier
SELECT c.CustomerName,
       COUNT(DISTINCT p.SupplierID) AS SuppliersPurchased
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(DISTINCT p.SupplierID) > 1;

-- 8 display the product ordered in the highest quantity
SELECT p.ProductName,
       SUM(od.Quantity) AS TotalQuantity
FROM Products p
JOIN OrderDetails od
ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC
LIMIT 1;

-- 9 display the first three characters of product name whose price is above the average product price
SELECT ProductName,
       SUBSTRING(ProductName,1,3) AS FirstThreeCharacters
FROM Products
WHERE Price >
(
    SELECT AVG(Price)
    FROM Products
);

-- 10 display customer names in uppercase along with their total purchase amount
SELECT UPPER(c.CustomerName) AS CustomerName,
       SUM(od.Quantity * p.Price) AS TotalPurchase
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName;


-- level 3
-- 1 find customers whose total purchase amount is greater than the average customer purchase
SELECT c.CustomerName,
       SUM(od.Quantity * p.Price) AS TotalPurchase
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(od.Quantity * p.Price) >
(
    SELECT AVG(CustomerTotal)
    FROM
    (
        SELECT SUM(od.Quantity * p.Price) AS CustomerTotal
        FROM Orders o
        JOIN OrderDetails od
        ON o.OrderID = od.OrderID
        JOIN Products p
        ON od.ProductID = p.ProductID
        GROUP BY o.CustomerID
    ) AS AvgTable
);

-- 2 display suppliers whose products have never appeared in any order
SELECT SupplierName
FROM Suppliers
WHERE SupplierID IN
(
    SELECT SupplierID
    FROM Products
    WHERE ProductID NOT IN
    (
        SELECT ProductID
        FROM OrderDetails
    )
);

-- 3 find the customer who placed the maximum number of orders
SELECT c.CustomerName,
       COUNT(o.OrderID) AS TotalOrders
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalOrders DESC
LIMIT 1;

-- 4 display the second highest priced product
SELECT ProductName,
       Price
FROM Products
WHERE Price =
(
    SELECT MAX(Price)
    FROM Products
    WHERE Price <
    (
        SELECT MAX(Price)
        FROM Products
    )
);

-- 5 find products whose prices are greater  than the average price of products in their supplier group
SELECT p1.ProductName,
       p1.Price,
       p1.SupplierID
FROM Products p1
WHERE p1.Price >
(
    SELECT AVG(p2.Price)
    FROM Products p2
    WHERE p1.SupplierID = p2.SupplierID
);

-- 6 display cities having more than three customers
SELECT City,
       COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY City
HAVING COUNT(*) > 3;

-- 7 find customers who purchased the most expensive product
SELECT DISTINCT c.CustomerName
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
WHERE p.Price =
(
    SELECT MAX(Price)
    FROM Products
);

-- 8 display products ordered by at least five different customers
SELECT p.ProductName,
       COUNT(DISTINCT o.CustomerID) AS TotalCustomers
FROM Products p
JOIN OrderDetails od
ON p.ProductID = od.ProductID
JOIN Orders o
ON od.OrderID = o.OrderID
GROUP BY p.ProductID, p.ProductName
HAVING COUNT(DISTINCT o.CustomerID) >= 5;

-- 9 find suppliers contributing the higest revenue
SELECT s.SupplierName,
       SUM(od.Quantity * p.Price) AS Revenue
FROM Suppliers s
JOIN Products p
ON s.SupplierID = p.SupplierID
JOIN OrderDetails od
ON p.ProductID = od.ProductID
GROUP BY s.SupplierID, s.SupplierName
ORDER BY Revenue DESC
LIMIT 1;

-- 10 display products whose names contain exaclty six characters
SELECT ProductName
FROM Products
WHERE LENGTH(ProductName) = 6;
