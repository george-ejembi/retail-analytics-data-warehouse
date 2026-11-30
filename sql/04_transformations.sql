-- Idempotent dimension refresh for this demonstration (full refresh, not SCD2).
TRUNCATE TABLE dw.fact_sales, dw.dim_date, dw.dim_product, dw.dim_customer RESTART IDENTITY CASCADE;

INSERT INTO dw.dim_customer (customer_id, customer_name, city, signup_date)
SELECT customer_id, CONCAT(first_name, ' ', last_name), city, signup_date
FROM raw.customers;

INSERT INTO dw.dim_product (product_id, product_name, category, unit_cost)
SELECT product_id, product_name, category, unit_cost FROM raw.products;

INSERT INTO dw.dim_date (date_key, full_date, year, quarter, month, month_name)
SELECT DISTINCT TO_CHAR(order_date, 'YYYYMMDD')::INT, order_date,
       EXTRACT(YEAR FROM order_date)::INT, EXTRACT(QUARTER FROM order_date)::INT,
       EXTRACT(MONTH FROM order_date)::INT, TO_CHAR(order_date, 'Month')
FROM raw.orders;

INSERT INTO dw.fact_sales
(order_item_id, order_id, customer_key, product_key, date_key, quantity, unit_price, sales_amount)
SELECT i.order_item_id, o.order_id, dc.customer_key, dp.product_key,
       TO_CHAR(o.order_date, 'YYYYMMDD')::INT, i.quantity, i.unit_price,
       (i.quantity * i.unit_price)::NUMERIC(14,2)
FROM raw.order_items i
JOIN raw.orders o ON o.order_id = i.order_id
JOIN dw.dim_customer dc ON dc.customer_id = o.customer_id
JOIN dw.dim_product dp ON dp.product_id = i.product_id
WHERE o.status = 'completed';
