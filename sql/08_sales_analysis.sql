-- 08_sales_analysis.sql
-- The numbers behind the README findings. Sales = unit price x quantity x (1 - discount).

-- Totals: sales, orders, customers
SELECT CAST(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS decimal(12,2)) AS TotalSales,
       COUNT(DISTINCT o.OrderID)    AS Orders,
       COUNT(DISTINCT o.CustomerID) AS Customers
FROM Orders o
JOIN [Order Details] od ON od.OrderID = o.OrderID;

-- Sales by month (the data runs from July 1996 to early May 1998)
SELECT FORMAT(o.OrderDate, 'yyyy-MM') AS OrderMonth,
       CAST(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS decimal(12,2)) AS Sales
FROM Orders o
JOIN [Order Details] od ON od.OrderID = o.OrderID
GROUP BY FORMAT(o.OrderDate, 'yyyy-MM')
ORDER BY OrderMonth;

-- Same months, year over year: Jan-Apr 1997 vs Jan-Apr 1998
SELECT YEAR(o.OrderDate) AS OrderYear,
       CAST(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS decimal(12,2)) AS JanToAprSales
FROM Orders o
JOIN [Order Details] od ON od.OrderID = o.OrderID
WHERE MONTH(o.OrderDate) BETWEEN 1 AND 4
  AND YEAR(o.OrderDate) IN (1997, 1998)
GROUP BY YEAR(o.OrderDate)
ORDER BY OrderYear;

-- Same months, year over year: Jul-Dec 1996 vs Jul-Dec 1997
SELECT YEAR(o.OrderDate) AS OrderYear,
       CAST(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS decimal(12,2)) AS JulToDecSales
FROM Orders o
JOIN [Order Details] od ON od.OrderID = o.OrderID
WHERE MONTH(o.OrderDate) BETWEEN 7 AND 12
  AND YEAR(o.OrderDate) IN (1996, 1997)
GROUP BY YEAR(o.OrderDate)
ORDER BY OrderYear;

-- Top 10 customers and their share of total sales
WITH CustomerSales AS (
    SELECT c.CompanyName,
           SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS Sales
    FROM Orders o
    JOIN [Order Details] od ON od.OrderID = o.OrderID
    JOIN Customers c ON c.CustomerID = o.CustomerID
    GROUP BY c.CompanyName
)
SELECT TOP (10)
       CompanyName,
       CAST(Sales AS decimal(12,2)) AS Sales,
       CAST(100.0 * Sales / SUM(Sales) OVER () AS decimal(5,1)) AS PctOfTotal
FROM CustomerSales
ORDER BY Sales DESC;

-- Share of sales by category
WITH CategorySales AS (
    SELECT cat.CategoryName,
           SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS Sales
    FROM [Order Details] od
    JOIN Products p ON p.ProductID = od.ProductID
    JOIN Categories cat ON cat.CategoryID = p.CategoryID
    GROUP BY cat.CategoryName
)
SELECT CategoryName,
       CAST(Sales AS decimal(12,2)) AS Sales,
       CAST(100.0 * Sales / SUM(Sales) OVER () AS decimal(5,1)) AS PctOfTotal
FROM CategorySales
ORDER BY Sales DESC;

-- Share of sales by ship country (top 5)
WITH CountrySales AS (
    SELECT o.ShipCountry,
           SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS Sales
    FROM Orders o
    JOIN [Order Details] od ON od.OrderID = o.OrderID
    GROUP BY o.ShipCountry
)
SELECT TOP (5)
       ShipCountry,
       CAST(Sales AS decimal(12,2)) AS Sales,
       CAST(100.0 * Sales / SUM(Sales) OVER () AS decimal(5,1)) AS PctOfTotal
FROM CountrySales
ORDER BY Sales DESC;
