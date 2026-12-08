-- Q03
-- Business problem: Which categories earn the most?
-- Question: What are the gross sales by category for delivered orders?

USE quickbasket;

-- Query:
SELECT p.category,
       SUM(i.quantity * i.unit_price) AS gross_sales,
       ROUND(100 * SUM(i.quantity * i.unit_price)
             / SUM(SUM(i.quantity * i.unit_price)) OVER (), 1) AS pct_share
FROM order_items i
JOIN orders o ON o.order_id = i.order_id
JOIN products p ON p.product_id = i.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY gross_sales DESC;

-- Key insight: Staples give 48.4% of gross sales (₹21.3 lakh). Household (15.3%) and Personal Care (14.4%) follow. Fruits & Vegetables give only 2.6%.
-- Recommendation: Protect Staples stock and pricing. Add combo offers to grow low-share categories like Fruits & Vegetables.
