-- 02_product_vendor_label.sql
-- Builds a readable "Product by Supplier" label with CONCAT.
-- Filtered to products whose name starts with "Ch".

SELECT p.ProductName,
       s.CompanyName AS Supplier,
       CONCAT(p.ProductName, ' by ', s.CompanyName) AS VendorLabel
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.ProductName LIKE 'Ch%'
ORDER BY p.ProductName;
