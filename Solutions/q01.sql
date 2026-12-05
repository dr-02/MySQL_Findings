-- Q01
-- Business problem: Which cities need more focus?
-- Questions: What are the delivered orders and gross sales by city?

USE quickbasket;

-- Query:
SELECT s.city,
       COUNT(DISTINCT o.order_id) AS delivered_orders,
       SUM(i.quantity * i.unit_price) AS gross_sales
FROM orders o
JOIN stores s ON s.store_id = o.store_id
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY s.city
ORDER BY gross_sales DESC;

-- Key insight: Bengaluru has the lowest gross sales (₹7.99 lakh), about 19% below Kolkata (₹9.85 lakh). Mumbai has the fewest delivered orders (1,190).
-- Improvment: Focus on Bengaluru and Mumbai: test repeat-order offers and local marketing, then track monthly orders and sales.
