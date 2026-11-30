# Data Dictionary

## Operational tables
| Table | Grain | Key fields |
|---|---|---|
| raw.customers | One row per customer | customer_id (PK), email, city, signup_date |
| raw.products | One row per product | product_id (PK), category, unit_price, unit_cost |
| raw.orders | One row per order | order_id (PK), customer_id (FK), order_date, status |
| raw.order_items | One row per order line | order_item_id (PK), order_id (FK), product_id (FK), quantity |
| raw.payments | One row per payment | payment_id (PK), order_id (FK), payment_method, payment_status |

## Dimensional tables
| Table | Grain | Purpose |
|---|---|---|
| dw.dim_customer | One row per customer | Customer descriptive attributes |
| dw.dim_product | One row per product | Product and category attributes |
| dw.dim_date | One row per calendar date represented in orders | Calendar slicing |
| dw.fact_sales | One row per order item for completed orders | Additive sales measures |

## Metric definitions
- Revenue: quantity multiplied by transaction unit price for completed orders only.
- Completed orders: distinct order IDs represented in the sales fact.
- Average order value: completed-order revenue divided by distinct completed orders.
- Gross profit estimate: sales amount less product unit cost multiplied by quantity. This excludes discounts, shipping, tax and overhead.
