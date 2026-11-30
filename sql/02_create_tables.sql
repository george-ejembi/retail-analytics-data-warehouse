CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS dw;

CREATE TABLE IF NOT EXISTS raw.customers (
 customer_id INT PRIMARY KEY, first_name TEXT NOT NULL, last_name TEXT NOT NULL,
 email TEXT NOT NULL UNIQUE, city TEXT, signup_date DATE
);
CREATE TABLE IF NOT EXISTS raw.products (
 product_id INT PRIMARY KEY, product_name TEXT NOT NULL, category TEXT NOT NULL,
 unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price > 0),
 unit_cost NUMERIC(12,2) NOT NULL CHECK (unit_cost >= 0)
);
CREATE TABLE IF NOT EXISTS raw.orders (
 order_id INT PRIMARY KEY, customer_id INT NOT NULL REFERENCES raw.customers(customer_id),
 order_date DATE NOT NULL, status TEXT NOT NULL CHECK (status IN ('completed','cancelled','pending'))
);
CREATE TABLE IF NOT EXISTS raw.order_items (
 order_item_id INT PRIMARY KEY, order_id INT NOT NULL REFERENCES raw.orders(order_id),
 product_id INT NOT NULL REFERENCES raw.products(product_id),
 quantity INT NOT NULL CHECK (quantity > 0), unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price > 0)
);
CREATE TABLE IF NOT EXISTS raw.payments (
 payment_id INT PRIMARY KEY, order_id INT NOT NULL REFERENCES raw.orders(order_id),
 payment_date DATE NOT NULL, payment_method TEXT NOT NULL,
 payment_status TEXT NOT NULL CHECK (payment_status IN ('paid','failed','refunded'))
);

CREATE TABLE IF NOT EXISTS dw.dim_customer (
 customer_key BIGSERIAL PRIMARY KEY, customer_id INT UNIQUE NOT NULL,
 customer_name TEXT NOT NULL, city TEXT, signup_date DATE
);
CREATE TABLE IF NOT EXISTS dw.dim_product (
 product_key BIGSERIAL PRIMARY KEY, product_id INT UNIQUE NOT NULL,
 product_name TEXT NOT NULL, category TEXT NOT NULL, unit_cost NUMERIC(12,2)
);
CREATE TABLE IF NOT EXISTS dw.dim_date (
 date_key INT PRIMARY KEY, full_date DATE UNIQUE NOT NULL,
 year INT NOT NULL, quarter INT NOT NULL, month INT NOT NULL, month_name TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS dw.fact_sales (
 sales_key BIGSERIAL PRIMARY KEY, order_item_id INT UNIQUE NOT NULL,
 order_id INT NOT NULL, customer_key BIGINT NOT NULL REFERENCES dw.dim_customer(customer_key),
 product_key BIGINT NOT NULL REFERENCES dw.dim_product(product_key),
 date_key INT NOT NULL REFERENCES dw.dim_date(date_key),
 quantity INT NOT NULL, unit_price NUMERIC(12,2) NOT NULL,
 sales_amount NUMERIC(14,2) NOT NULL
);
