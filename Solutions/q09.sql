-- Q09
-- Business problem: Who should get a first-order offer?
-- Question: Which customers signed up but never ordered?

USE quickbasket;

-- Query:
SELECT c.customer_id, c.customer_name, c.city, c.acquisition_channel
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Key insight: 91 of 1,500 customers (about 6%) signed up but never ordered. Hyderabad has the most (25), and Organic has the most by channel (30).
-- Recommendation: Send these 91 a first-order offer, such as free delivery or a small discount, starting with Hyderabad. Track how many convert.
