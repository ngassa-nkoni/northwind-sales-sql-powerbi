-- 04_extended_price.sql
-- Extended price = unit price x quantity x (1 - discount): the real dollar value of each order line.
-- This is the same logic as the ExtendedPrice column used in the Power BI report.

SELECT od.OrderID,
       p.ProductName,
       od.UnitPrice,
       od.Quantity,
       od.Discount,
       CAST(od.UnitPrice * od.Quantity * (1 - od.Discount) AS decimal(10,2)) AS ExtendedPrice
FROM [Order Details] od
JOIN Products p ON p.ProductID = od.ProductID
WHERE od.UnitPrice BETWEEN 20 AND 50
ORDER BY ExtendedPrice DESC;
