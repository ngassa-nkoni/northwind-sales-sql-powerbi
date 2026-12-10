-- 01_create_database.sql
-- Creates an empty Northwind database in SQL Server.
-- Next, run Microsoft's official Northwind script (instnwnd.sql) to create and load the tables:
-- https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs
-- (instnwnd.sql does not create the database itself, so this step comes first.)

CREATE DATABASE Northwind;
GO

USE Northwind;
GO

-- Quick check after loading: 830 orders, 2,155 order lines, 77 products.
SELECT (SELECT COUNT(*) FROM Orders)          AS Orders,
       (SELECT COUNT(*) FROM [Order Details]) AS OrderLines,
       (SELECT COUNT(*) FROM Products)        AS Products;
