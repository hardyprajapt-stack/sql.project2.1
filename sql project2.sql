CREATE DATABASE DataTransformerProject;
USE DataTransformerProject;

-- create Customers table
CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    City VARCHAR(50)
);

 -- ADD CUSTOMER RECORDS
 
INSERT INTO Customers VALUES
(1, "john", "doe", "john@gmail.com", "new york"),
(2, "jane", "smith", "jane@gmail.com", "los angels"),
(3, "michal", "brown", "michal@gmail.com", "chicago"),
(4, "emily", "davis", "emily@gmail.com", "houston");


--  create order table
CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--  ADD ORDER RECORDS
INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-07-05', 300.00),
(104, 3, '2023-07-07', 450.25),
(105, 2, '2023-07-10', 120.00);

CREATE TABLE Employees (
	EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- ADD EMPLOYEE RECORDS

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'David', 'Wilson', 'IT', '2019-06-11', 70000.00),
(4, 'Nancy', 'Taylor', 'Finance', '2022-02-05', 48000.00),
(5, 'Chris', 'Martin', 'Sales', '2018-08-22', 65000.00);


-- 1 show customer details with thier orders
--   1 inner join

SELECT 
	Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    orders.orderID,
    orders.orderDate,
	orders.TotalAmount
FROM Customers
INNER JOIN Orders
on  Customers.CustomerID = Orders.CustomerID;

--  2 show all customers (even if no orders)
 --  LEFT JOIN

SELECT 
	Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    orders.orderID,
	orders.TotalAmount
FROM Customers
LEFT JOIN Orders
on  Customers.CustomerID = Orders.CustomerID;


-- 3 show all orders with customer details


SELECT 
	Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    orders.orderID,
	orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
on  Customers.CustomerID = Orders.CustomerID;

--  4 full join using union

SELECT 
	Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    orders.orderID,
	orders.TotalAmount
FROM Customers
LEFT JOIN Orders
on  Customers.CustomerID = Orders.CustomerID

UNION 

SELECT 
	Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    orders.orderID,
	orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
on  Customers.CustomerID = Orders.CustomerID;


-- 5 customers whose orders are above average

SELECT DISTINCT CustomerID
FROM Orders
WHERE TotalAmount > 
(
	SELECT AVG(TotalAmount)
    FROM Orders
);

-- 6 Employees Earning more than Average salary

SELECT * 
FROM Employees
WHERE salary > 
( 
	SELECT AVG(Salary)
    FROM Employees
);


-- 7 get order year and month
SELECT 
	OrderID,
    year(OrderDate) AS OrderYear,
    Month(Orderdate) As OrderMonth
FROM Orders;


-- 8 days passed since order date
SELECT 
	OrderID,
    Orderdate,
    DATEDIFF(CURDATE(),OrderDate) AS DaysDifference
FROM Orders;

 -- 9 display date in readable format
 
 SELECT
	OrderID,
    DATE_FORMAT(OrderDate,"%d-%m-%y") AS Formattedate
FROM Orders;

--  10 Combine first and last name
SELECT 
concat(FirstName," ", LastName) AS FullName
FROM Customers;


-- 11 replace string
SELECT
	REPLACE(FirstName , "john", "jonathan") AS UpdateName
FROM Customers;

-- 12 converts names to upper and lower case
SELECT 
    UPPER(FirstName) AS FirstNameUpper,
    LOWER(LastName) AS LastNameLower
FROM Customers;


-- 13  remove extra spaces from email
SELECT
	TRIM(Email) AS CleanEmail
FROM Customers;

-- 14 calculate Running total of morders
 
SELECT
	OrderID,
    CustomerID,
    TotalAmount,
    SUM(TotalAmount) OVER(ORDER BY OrderID) AS RunningTotal
FROM Orders;


-- 15 rank order by Amount
SELECT
	OrderID,
    TotalAmount,
    Rank() OVER(ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;


-- 16 apply dicaunt based on order amount
SELECT 
	OrderID,
    TotalAmount,
    CASE 
		WHEN TotalAmount > 1000 THEN "10% Discount"
        WHEN TotalAmount > 500 THEN "5% Discount"
        ELSE "NO Discount"
	END AS DiscountOffer
FROM Orders;

-- 17 Categorize Employee salary
SELECT 
	EmployeeID,
    FirstName,
    Salary,
    CASE
		WHEN Salary >= 70000 THEN "High"
        WHEN Salary >= 50000 THEN "Medium"
        ELSE "Low"
	END AS SalaryCategory
FROM EMployees;
        
-- View All Tables
SELECT * FROM customers;

SELECT * FROM Orders;

SELECT * FROM Employees;


