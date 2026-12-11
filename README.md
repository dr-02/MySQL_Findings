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
| 2 | *Sunflower Oil 1 L leads with 6,095 units, far ahead of Potato Chips (2,293) and Curd (1,565).* | *Set high reorder levels for these top 10 and never let them run out. Review the oil's stock first.* |
| 3 | *Staples give 48.4% of gross sales (₹21.3 lakh). Household (15.3%) and Personal Care (14.4%) follow. Fruits & Vegetables give only 2.6%.* | *Protect Staples stock and pricing. Add combo offers to grow low-share categories like Fruits & Vegetables.* |
| 4 | *UPI is 54.99% of orders. COD is 18.85%, Card 18.27% and Wallet 7.88%.* | *Keep UPI reliable and offer UPI cashback. Nudge COD users to prepaid to cut cash handling and cancellations.* |
| 5 | *Whitefield has the highest cancellation rate (13.02%), then Dwarka (10.91%) and Madhapur (10.31%). Andheri has the lowest (4.55%).* | *Audit these top 3 stores for stock-outs and slow delivery. Copy Andheri's practices.* |
| 6 | *Only two stores are slow: Whitefield (24.6 min) and Dwarka (21.6 min). The other 8 average about 16 minutes.* | *Add delivery partners or check dark-store layout at these 2 stores. Both also appear in the top 3 for cancellations in Q5, so slow delivery is a likely cause.* |
| 7 | *The evening peak is 18:00–21:59, with 19:00 busiest (906 orders). A smaller morning rush is at 8:00–9:59.* | *Schedule more delivery partners from 18:00 to 22:00, plus a smaller morning shift. Keep staffing lean in the afternoon.* |
| 8 | *Referral customers order most (6.10 per customer), then Organic (5.66) and Google Ads (5.02). Instagram Ads brings 407 customers but only 3.01 orders each.* | *Increase referral rewards. Review Instagram Ads targeting and spend, since it brings many customers who order less.* |
| 9 | *91 of 1,500 customers (about 6%) signed up but never ordered. Hyderabad has the most (25), and Organic has the most by channel (30)* | *Send these 91 a first-order offer, such as free delivery or a small discount, starting with Hyderabad. Track how many convert.* |
| 10 | *75 store-product pairs need restocking. New Town (13), Andheri (12) and Salt Lake (10) have the most. Some are nearly empty, such as Energy Drink at Indiranagar (0 in stock).* | *Raise purchase orders now, starting with stock-outs and fast-moving items. Set automatic reorder alerts.* |

## Skills demonstrated
Joins, aggregations, `GROUP BY`, `HAVING`, `CASE`, subqueries, date and time functions, business recommendations.
