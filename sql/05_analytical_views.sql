CREATE OR REPLACE VIEW dw.vw_monthly_sales AS
SELECT d.year, d.month, d.month_name,
       SUM(f.sales_amount) AS revenue,
       COUNT(DISTINCT f.order_id) AS completed_orders,
       ROUND(SUM(f.sales_amount) / NULLIF(COUNT(DISTINCT f.order_id),0),2) AS average_order_value
FROM dw.fact_sales f JOIN dw.dim_date d USING(date_key)
GROUP BY d.year, d.month, d.month_name;

CREATE OR REPLACE VIEW dw.vw_category_performance AS
SELECT p.category, SUM(f.sales_amount) AS revenue,
       SUM(f.quantity) AS units_sold,
       ROUND(SUM(f.sales_amount - (p.unit_cost * f.quantity)),2) AS gross_profit_estimate
FROM dw.fact_sales f JOIN dw.dim_product p USING(product_key)
GROUP BY p.category;

CREATE OR REPLACE VIEW dw.vw_customer_value AS
SELECT c.customer_id, c.customer_name, c.city,
       SUM(f.sales_amount) AS lifetime_revenue,
       COUNT(DISTINCT f.order_id) AS completed_orders
FROM dw.fact_sales f JOIN dw.dim_customer c USING(customer_key)
GROUP BY c.customer_id, c.customer_name, c.city;
