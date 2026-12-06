# QuickBasket: SQL Business Analysis (MySQL)

Solving 10 business problems for a fictional quick-commerce grocery company using MySQL.

> **Note:** The data is synthetic and created for portfolio practice.

## Objective
Use SQL to study sales, customers, payments, delivery and inventory, then suggest business actions.

## Dataset
Period: 1 Nov 2025 to 31 Oct 2026 | 5 cities | 10 stores

| Table | Rows | Contents |
|---|---|---|
| stores | 10 | Store name, city, opening date |
| customers | 1,500 | City, signup date, acquisition channel |
| products | 44 | Category, selling price, cost price |
| delivery_partners | 60 | Home store, vehicle type |
| orders | 7,383 | Order and delivery time, status, payment, discount, rating |
| order_items | 17,417 | Product, quantity, unit price |
| inventory | 440 | Stock and reorder level as of 31 Oct 2026 |

## Table relationships
- `orders` → `customers`, `stores`, `delivery_partners`
- `order_items` → `orders`, `products`
- `inventory` → `stores`, `products`
- `delivery_partners` → `stores`

## Setup
1. Install MySQL 8.0+ and MySQL Workbench.
2. Open `quickbasket.sql` and run the full script.
3. Run `USE quickbasket;` before your queries.

**Warning:** the script drops and recreates the `quickbasket` database.

## Business questions

| # | Business problem | Question | SQL concepts |
|---|---|---|---|
| 1 | Which cities need more focus? | What are the delivered orders and gross sales by city? | `JOIN`, `GROUP BY` |
| 2 | Which products should always be available? | What are the top 10 products by quantity sold in delivered orders? | `SUM`, `ORDER BY`, `LIMIT` |
| 3 | Which categories earn the most? | What are the gross sales by category for delivered orders? | `JOIN`, `SUM` |
| 4 | How do customers prefer to pay? | What are the order count and % share by payment method? | `COUNT`, subquery |
| 5 | Where are orders being cancelled? | What is the cancellation % for each store? | `CASE`, `SUM` |
| 6 | Which stores deliver slowly? | Which stores have an average delivery time above 18 minutes? | `TIMESTAMPDIFF`, `HAVING` |
| 7 | When are more delivery partners needed? | How many orders are placed in each hour of the day? | `HOUR`, `GROUP BY` |
| 8 | Which marketing channel brings active customers? | What are the customer count and average orders per customer by channel? | `LEFT JOIN`, `COUNT(DISTINCT)` |
| 9 | Who should get a first-order offer? | Which customers signed up but never ordered? | `LEFT JOIN`, `IS NULL` |
| 10 | What needs restocking? | Which store-product pairs are at or below reorder level? | `JOIN`, `WHERE` |

**Gross sales** = `SUM(quantity * unit_price)`, before discounts and delivery fees.

## Findings and recommendations
Queries are saved in `solutions/` (`q01.sql` to `q10.sql`).

| # | Key finding | Recommendation |
|---|---|---|
| 1 | *Bengaluru has the lowest gross sales (₹7.99 lakh), about 19% below Kolkata (₹9.85 lakh). Mumbai has the fewest delivered orders (1,190).* | *Focus on Bengaluru and Mumbai: test repeat-order offers and local marketing, then track monthly orders and sales.* |
| 2 | *To be added* | *To be added* |
| 3 | *To be added* | *To be added* |
| 4 | *To be added* | *To be added* |
| 5 | *To be added* | *To be added* |
| 6 | *To be added* | *To be added* |
| 7 | *To be added* | *To be added* |
| 8 | *To be added* | *To be added* |
| 9 | *To be added* | *To be added* |
| 10 | *To be added* | *To be added* |

## Skills demonstrated
Joins, aggregations, `GROUP BY`, `HAVING`, `CASE`, subqueries, date and time functions, business recommendations.
