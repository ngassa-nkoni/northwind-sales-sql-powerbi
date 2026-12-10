# Northwind Sales Analysis (SQL Server + Power BI)

**Business question:** Where does Northwind's revenue come from, and how exposed is the business to a few customers, markets and products?

## Recommendation

Sales are growing fast. January to April 1998 brought in $422K, up 121% on the same months of 1997. But three customers produce 25.2% of all revenue, so Northwind should put a dedicated account plan around QUICK-Stop, Ernst Handel and Save-a-lot and actively grow its next tier of customers. Each of those next customers is worth about half as much ($51K or less).

![Northwind Sales Dashboard](images/dashboard.png)

[Full dashboard (PDF)](powerbi/Northwind_Sales_Dashboard.pdf)

## Key findings

- **Sales more than doubled year over year: $422K in Jan–Apr 1998 vs $191K in Jan–Apr 1997 (+121%).** I compared matching months because the data starts in July 1996 and stops in early May 1998. Jul–Dec 1997 was also up 61% on Jul–Dec 1996, so the growth is speeding up, not a one-off spike.
- **Three customers bring in 25.2% of revenue.** QUICK-Stop ($110K), Ernst Handel ($105K) and Save-a-lot Markets ($104K) each sell about twice as much as the #4 customer, Rattlesnake Canyon Grocery ($51K). I ranked all 89 customers by discounted sales. Losing any one of the top three would cost about 8% of sales.
- **The USA (19.4%) and Germany (18.2%) make up 37.6% of sales.** Together they sell almost 4x the #3 market, Austria (10.1%). I mapped sales by ship country. This is where sales and shipping effort pays off most.
- **One product, Côte de Blaye, is 11.2% of all sales ($141K), 1.8x the next product ($80K).** I ranked the 77 products by discounted sales. Beverages (21.2%) and Dairy (18.5%) lead the categories, so stock-outs or price changes on a few lines would hit revenue hard.

| Monthly trend | Customer concentration |
| --- | --- |
| ![Sales per month](images/sales-per-month.png) | ![Top 10 customers](images/top-10-customers.png) |

## How I built it

1. **Data source:** Microsoft's Northwind sample database (830 orders, 2,155 order lines, July 1996 to May 1998), loaded into SQL Server 2025 running in Docker and explored in DBeaver.
2. **SQL:** scripts in [`sql/`](sql) build labels with CONCAT, calculate extended price, inventory value and discounted prices, and check every number in this README ([`08_sales_analysis.sql`](sql/08_sales_analysis.sql)).
3. **Model:** Power BI imports the tables straight from SQL Server. `Order Details` is the fact table. It links to `Orders`, which links on to `Customers` and `Employees`, and to `Products`, which links on to `Categories`.
4. **Measures:** an `ExtendedPrice` column takes discounts off each order line, and Total Sales, Total Orders and Customers Served are built on top of it. See [`powerbi/measures.md`](powerbi/measures.md).
5. **Report:** one page with a KPI card, monthly trend, category mix, top 10 customers, a country map, sales by employee and a top 10 products treemap.

## Data-quality notes and limitations

- **Partial periods:** the data starts in July 1996 and ends in early May 1998. May 1998 has only $18K of sales, which is why the trend line drops at the end. That is why I compare the same months across years instead of full years.
- **Discounts:** the database stores list price and discount on separate columns. Summing `UnitPrice x Quantity` alone would overstate sales, so every figure uses the discounted extended price.
- **Customers with no orders:** 91 customers are on file, but only 89 placed orders. Counts use customers who actually ordered.
- **CSV export:** `employees.csv` has unquoted line breaks and commas in some addresses, so a plain CSV reader splits rows. The report reads from SQL Server, where the table is clean (see [`data/README.md`](data/README.md)).
- Northwind is sample data from the 1990s, so this shows the method rather than a live business.

## Repo contents

| Folder | What's inside |
| --- | --- |
| [`sql/`](sql) | Numbered SQL Server scripts, from database setup to the sales analysis |
| [`powerbi/`](powerbi) | The `.pbix` report, a PDF export and the DAX measures |
| [`images/`](images) | Dashboard screenshots |
| [`data/`](data) | CSV copy of the Northwind tables and where the data comes from |

Built for a Newman University course.

**Tools:** SQL Server 2025 (Docker) · T-SQL · DBeaver · Power BI Desktop · DAX
