-- Q07
-- Business problem: When are more delivery partners needed?
-- Question: How many orders are placed in each hour of the day?

USE quickbasket;

-- Query:
SELECT HOUR(order_time) AS order_hour, COUNT(*) AS total_orders
FROM orders
GROUP BY HOUR(order_time)
ORDER BY order_hour;

-- Key insight: The evening peak is 18:00–21:59, with 19:00 busiest (906 orders). A smaller morning rush is at 8:00–9:59.
-- Recommendation: Schedule more delivery partners from 18:00 to 22:00, plus a smaller morning shift. Keep staffing lean in the afternoon.
