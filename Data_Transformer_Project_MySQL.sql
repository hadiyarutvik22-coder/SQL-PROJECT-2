CREATE DATABASE IF NOT EXISTS data_transformer;
USE data_transformer;


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(150),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2) NOT NULL
);


INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);


SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;


SELECT o.OrderID, c.CustomerID, c.FirstName, c.LastName,
       o.OrderDate, o.TotalAmount
FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID;


SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID;

SELECT o.OrderID, o.CustomerID, c.FirstName, c.LastName,
       o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON o.CustomerID = c.CustomerID;


SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
UNION ALL
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL;


SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);


SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);



SELECT OrderID, OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;


SELECT OrderID, OrderDate, CURDATE() AS CurrentDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders;


SELECT OrderID, OrderDate,
       DATE_FORMAT(OrderDate, '%d-%m-%Y') AS FormattedOrderDate
FROM Orders;

SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;


SELECT CustomerID,
       REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName
FROM Customers;


SELECT EmployeeID,
       UPPER(FirstName) AS FirstNameUpper,
       LOWER(LastName) AS LastNameLower
FROM Employees;


SELECT CustomerID, TRIM(Email) AS CleanEmail
FROM Customers;

SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM Orders;


SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS AmountRank
FROM Orders;


SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN 10
           WHEN TotalAmount > 500 THEN 5
           ELSE 0
       END AS DiscountPercent,
       ROUND(TotalAmount *
           CASE
               WHEN TotalAmount > 1000 THEN 0.10
               WHEN TotalAmount > 500 THEN 0.05
               ELSE 0
           END, 2) AS DiscountAmount,
       ROUND(TotalAmount -
           TotalAmount *
           CASE
               WHEN TotalAmount > 1000 THEN 0.10
               WHEN TotalAmount > 500 THEN 0.05
               ELSE 0
           END, 2) AS FinalAmount
FROM Orders;


SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 55000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;

