-- Q08
-- Business problem: Which marketing channel brings active customers?
-- Question: What are the customer count and average orders per customer by channel?

USE quickbasket;

-- Query:
SELECT c.acquisition_channel,
       COUNT(DISTINCT c.customer_id) AS customers,
       COUNT(o.order_id) AS total_orders,
       ROUND(COUNT(o.order_id) / COUNT(DISTINCT c.customer_id), 2) AS avg_orders_per_customer
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.acquisition_channel
ORDER BY avg_orders_per_customer DESC;

-- Key insight: Referral customers order most (6.10 per customer), then Organic (5.66) and Google Ads (5.02). Instagram Ads brings 407 customers but only 3.01 orders each.
-- Recommendation: Increase referral rewards. Review Instagram Ads targeting and spend, since it brings many customers who order less.
