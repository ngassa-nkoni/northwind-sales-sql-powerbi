-- 05_inventory_value.sql
-- Inventory value = units in stock x unit price, for the Seafood category.

SELECT p.ProductID,
       p.ProductName,
       c.CategoryName,
       p.UnitsInStock,
       p.UnitPrice,
       CAST(p.UnitsInStock * p.UnitPrice AS decimal(12,2)) AS InventoryValue
FROM Products p
JOIN Categories c ON c.CategoryID = p.CategoryID
WHERE c.CategoryName = 'Seafood'
ORDER BY InventoryValue DESC;
