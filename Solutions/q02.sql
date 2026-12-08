-- Q02
-- Business problem: Which products should always be available?
-- Question: What are the top 10 products by quantity sold in delivered orders?

USE quickbasket;

-- Query:
SELECT p.product_name, SUM(i.quantity) AS units_sold
FROM order_items i
JOIN orders o ON o.order_id = i.order_id
JOIN products p ON p.product_id = i.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 10;

-- Key insight: Sunflower Oil 1 L leads with 6,095 units, far ahead of Potato Chips (2,293) and Curd (1,565).
-- Recommendation: Set high reorder levels for these top 10 and never let them run out. Review the oil's stock first.
