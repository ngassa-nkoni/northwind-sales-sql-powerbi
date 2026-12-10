-- 07_price_per_1000_units.sql
-- Price per 1,000 units, top 10 products.

SELECT TOP (10)
       p.ProductID,
       p.ProductName,
       p.UnitPrice,
       ROUND(CAST(p.UnitPrice AS decimal(10,4)) * 1000.0, 2) AS PricePer1000Units
FROM Products p
ORDER BY PricePer1000Units DESC;
