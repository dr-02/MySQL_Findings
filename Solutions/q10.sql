-- Q10
-- Business problem: What needs restocking?
-- Question: Which store-product pairs are at or below reorder level?

USE quickbasket;

-- Query:
SELECT s.store_name, p.product_name, v.stock_qty, v.reorder_level
FROM inventory v
JOIN stores s ON s.store_id = v.store_id
JOIN products p ON p.product_id = v.product_id
WHERE v.stock_qty <= v.reorder_level
ORDER BY v.stock_qty;

-- Key insight: 75 store-product pairs need restocking. New Town (13), Andheri (12) and Salt Lake (10) have the most. Some are nearly empty, such as Energy Drink at Indiranagar (0 in stock).
-- Recommendation: Raise purchase orders now, starting with stock-outs and fast-moving items. Set automatic reorder alerts.
