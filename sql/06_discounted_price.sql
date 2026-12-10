-- 06_discounted_price.sql
-- Price after a 20% discount, top 5 most expensive products.

SELECT TOP (5)
       p.ProductID,
       p.ProductName,
       p.UnitPrice,
       CAST(p.UnitPrice * 0.80 AS decimal(10,2)) AS DiscountedPrice_20pct
FROM Products p
ORDER BY DiscountedPrice_20pct DESC;
