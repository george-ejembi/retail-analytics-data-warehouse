-- Exception queries: each query should return zero rows for a clean dataset.
SELECT customer_id, COUNT(*) FROM raw.customers GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT order_id FROM raw.orders o LEFT JOIN raw.customers c USING(customer_id) WHERE c.customer_id IS NULL;
SELECT order_item_id FROM raw.order_items i LEFT JOIN raw.orders o USING(order_id) WHERE o.order_id IS NULL;
SELECT order_item_id FROM raw.order_items WHERE quantity <= 0 OR unit_price <= 0;
SELECT order_id, status FROM raw.orders WHERE status NOT IN ('completed','cancelled','pending');

-- Operational volume and status profile.
SELECT status, COUNT(*) AS order_count
FROM raw.orders GROUP BY status ORDER BY order_count DESC;
