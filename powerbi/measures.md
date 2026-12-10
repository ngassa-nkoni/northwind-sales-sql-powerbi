# DAX measures and calculated columns

All sales figures use **ExtendedPrice**, so discounts are taken off before anything is summed.

## Measures

| Measure | DAX | What it does |
| --- | --- | --- |
| Total Sales | `Total Sales = SUM('Order Details'[ExtendedPrice])` | Sums the dollar value of every order line, after discounts ($1.27M overall). |
| Total Orders | `Total Orders = DISTINCTCOUNT(Orders[OrderID])` | Counts unique orders, so an order with several products counts once (830). |
| Customers Served | `Customers Served = DISTINCTCOUNT(Orders[CustomerID])` | Counts customers who placed at least one order (89 of 91). |

## Calculated columns

| Column | Table | DAX | What it does |
| --- | --- | --- | --- |
| ExtendedPrice | Order Details | `ExtendedPrice = 'Order Details'[UnitPrice] * 'Order Details'[Quantity] * (1 - 'Order Details'[Discount])` | Unit price x quantity x (1 - discount): the real dollar value of each order line. |
| Order Month | Orders | `Order Month = FORMAT(Orders[OrderDate], "yyyy-MM")` | Turns the order date into a year-month label for the monthly sales trend. |
