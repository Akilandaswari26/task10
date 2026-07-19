create database task

use task

CREATE TABLE Orders
(
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Region VARCHAR(50),
    Category VARCHAR(50),
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2),
    Quantity INT
);


INSERT INTO Orders VALUES
('CA-1001','2024-01-05','C001','Akash','South','Furniture',2500,450,3),
('CA-1002','2024-01-10','C002','Priya','South','Technology',7200,1800,2),
('CA-1003','2024-01-15','C003','Rahul','North','Office Supplies',320,60,5),
('CA-1004','2024-02-02','C001','Akash','South','Technology',1800,400,1),
('CA-1005','2024-02-08','C004','Sneha','West','Furniture',5600,900,4),
('CA-1006','2024-02-18','C005','Arun','West','Technology',9100,2300,3),
('CA-1007','2024-03-04','C002','Priya','South','Office Supplies',450,70,6),
('CA-1008','2024-03-12','C006','Kiran','East','Furniture',1500,220,2),
('CA-1009','2024-03-18','C003','Rahul','North','Technology',6800,1600,2),
('CA-1010','2024-03-25','C007','Meena','East','Office Supplies',980,150,7),
('CA-1011','2024-04-02','C004','Sneha','West','Furniture',4200,800,2),
('CA-1012','2024-04-08','C008','Ravi','North','Technology',8300,2100,1),
('CA-1013','2024-04-15','C001','Akash','South','Furniture',1250,200,2),
('CA-1014','2024-04-20','C009','Divya','East','Technology',3900,950,1),
('CA-1015','2024-05-05','C010','Vijay','West','Office Supplies',650,90,8);

SELECT * FROM Orders;

---QUERY 1: CTE (WITH Clause) - Total Sales by Customer

WITH CustomerSales AS
(
    SELECT
        Customer_ID,
        SUM(Sales) AS TotalSales
    FROM Orders
    GROUP BY Customer_ID
)

SELECT *
FROM CustomerSales
ORDER BY TotalSales DESC;


--QUERY 2: Window Function - Rank Customers within each Region

SELECT
    Region,
    Customer_Name,
    Sales,

    RANK() OVER
    (
        PARTITION BY Region
        ORDER BY Sales DESC
    ) AS SalesRank

FROM Orders
ORDER BY Region, SalesRank;


---QUERY 3: Running Total of Sales

SELECT

    Order_Date,
    Sales,

    SUM(Sales) OVER
    (
        ORDER BY Order_Date
    ) AS RunningTotal

FROM Orders
ORDER BY Order_Date;


--QUERY 4: CASE Statement - Customer Segmentation

SELECT

    Customer_Name,
    Sales,

    CASE

        WHEN Sales >= 500 THEN 'High Value'

        WHEN Sales >= 100 THEN 'Medium Value'

        ELSE 'Low Value'

    END AS CustomerCategory

FROM Orders
ORDER BY Sales DESC;

---QUERY 5: Subquery in WHERE Clause Find orders whose sales are greater than average sales.

SELECT *

FROM Orders

WHERE Sales >

(
    SELECT AVG(Sales)
    FROM Orders
);




--QUERY 6: Subquery in SELECT Clause Compare each order's sales with overall average.

SELECT

    Order_ID,
    Customer_Name,
    Sales,

    (
        SELECT AVG(Sales)
        FROM Orders
    ) AS AverageSales,

    Sales -
    (
        SELECT AVG(Sales)
        FROM Orders
    ) AS DifferenceFromAverage

FROM Orders;


--QUERY 7: Date Function Monthly Sales Report

SELECT

    YEAR(Order_Date) AS SalesYear,

    MONTH(Order_Date) AS SalesMonth,

    SUM(Sales) AS TotalSales,

    COUNT(*) AS TotalOrders

FROM Orders

GROUP BY

    YEAR(Order_Date),
    MONTH(Order_Date)

ORDER BY

    SalesYear,
    SalesMonth;

	--QUERY 8: Combined Query CTE + Window Function + CASE

	WITH MonthlySales AS
(
    SELECT

        YEAR(Order_Date) AS SalesYear,

        MONTH(Order_Date) AS SalesMonth,

        SUM(Sales) AS MonthlySales

    FROM Orders

    GROUP BY

        YEAR(Order_Date),
        MONTH(Order_Date)
)

SELECT

    SalesYear,
    SalesMonth,
    MonthlySales,

    RANK() OVER
    (
        ORDER BY MonthlySales DESC
    ) AS SalesRank,

    CASE

        WHEN MonthlySales >= 10000 THEN 'Excellent'

        WHEN MonthlySales >= 5000 THEN 'Good'

        ELSE 'Needs Improvement'

    END AS Performance

FROM MonthlySales

ORDER BY SalesYear, SalesMonth;