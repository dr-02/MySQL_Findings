-- Q05
-- Business problem: Where are orders being cancelled?
-- Question: What is the cancellation % for each store?

USE quickbasket;

-- Query:
SELECT s.store_name, s.city,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN o.order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
       ROUND(100 * SUM(CASE WHEN o.order_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_pct
FROM orders o
JOIN stores s ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name, s.city
ORDER BY cancel_pct DESC;

-- Key insight: Whitefield has the highest cancellation rate (13.02%), then Dwarka (10.91%) and Madhapur (10.31%). Andheri has the lowest (4.55%).
-- Recommendation: Audit these top 3 stores for stock-outs and slow delivery. Copy Andheri's practices.
