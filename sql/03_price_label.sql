-- 03_price_label.sql
-- Formats price as a label, e.g. "Chef Anton's Gumbo Mix (21.35)".
-- Filtered to "Chef" products priced 10 to 30.

SELECT p.ProductName,
       p.UnitPrice,
       CONCAT(p.ProductName, ' (', FORMAT(p.UnitPrice, 'N2'), ')') AS PriceLabel
FROM Products p
WHERE p.ProductName LIKE '%Chef%'
  AND p.UnitPrice BETWEEN 10 AND 30
ORDER BY p.UnitPrice DESC;
