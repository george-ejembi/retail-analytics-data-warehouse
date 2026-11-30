-- 1. Monthly sales trend
SELECT * FROM dw.vw_monthly_sales ORDER BY year, month;

-- 2. Category contribution
SELECT category, revenue, units_sold, gross_profit_estimate,
       ROUND(100 * revenue / NULLIF(SUM(revenue) OVER (),0),2) AS revenue_share_pct
FROM dw.vw_category_performance ORDER BY revenue DESC;

-- 3. Top 10 customers
SELECT * FROM dw.vw_customer_value ORDER BY lifetime_revenue DESC LIMIT 10;

-- 4. Overall KPI snapshot
SELECT SUM(sales_amount) AS total_revenue,
       COUNT(DISTINCT order_id) AS completed_orders,
       ROUND(SUM(sales_amount) / NULLIF(COUNT(DISTINCT order_id),0),2) AS average_order_value
FROM dw.fact_sales;
