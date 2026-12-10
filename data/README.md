# Data

**Source:** Northwind, Microsoft's sample sales database for a small food and drink trading company. It covers 830 orders from July 1996 to early May 1998.

- **SQL Server version:** run `instnwnd.sql` from Microsoft's [sql-server-samples repo](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs) after `sql/01_create_database.sql`.
- **CSV copy (this folder):** the same tables as plain CSV files, so you can look at the data without installing SQL Server. All 7 files together are about 250 KB.

| File | Rows | What it holds |
| --- | --- | --- |
| orders.csv | 830 | One row per order: customer, employee, order date, ship country |
| order-details.csv | 2,155 | One row per product on an order: unit price, quantity, discount |
| products.csv | 77 | Product name, category, supplier, price, stock |
| customers.csv | 91 | Customer company names and locations (89 of them placed orders) |
| employees.csv | 9 | Sales staff (see note below) |
| categories.csv | 8 | Product categories |
| shippers.csv | 3 | Shipping companies |

**Note:** `employees.csv` has line breaks and commas inside some address fields that are not wrapped in quotes, so a plain CSV reader splits those rows. The Power BI report reads from SQL Server, where this table is clean.
