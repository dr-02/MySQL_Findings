-- Q06
-- Business problem: Which stores deliver slowly?
-- Question: Which stores have an average delivery time above 18 minutes?

USE quickbasket;

-- Query:
SELECT s.store_name, s.city,
       ROUND(AVG(TIMESTAMPDIFF(MINUTE, o.order_time, o.delivered_time)), 1) AS avg_delivery_min
FROM orders o
JOIN stores s ON s.store_id = o.store_id
WHERE o.delivered_time IS NOT NULL
GROUP BY s.store_id, s.store_name, s.city
HAVING avg_delivery_min > 18
ORDER BY avg_delivery_min DESC;

-- Key insight: Only two stores are slow: Whitefield (24.6 min) and Dwarka (21.6 min). The other 8 average about 16 minutes.
-- Recommendation: Add delivery partners or check dark-store layout at these 2 stores. Both also appear in the top 3 for cancellations in Q5, so slow delivery is a likely cause.
