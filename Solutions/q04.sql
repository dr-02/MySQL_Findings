-- Q04
-- Business problem: How do customers prefer to pay?
-- Question: What are the order count and % share by payment method?

USE quickbasket;

-- Query:
SELECT payment_method,
       COUNT(*) AS total_orders,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_share
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- Key insight: UPI is 54.99% of orders. COD is 18.85%, Card 18.27% and Wallet 7.88%.
-- Recommendation: Keep UPI reliable and offer UPI cashback. Nudge COD users to prepaid to cut cash handling and cancellations.
