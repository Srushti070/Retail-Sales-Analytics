-- =============================================
-- Project: Global Electronics Retail Analytics
-- Milestone 3: Create Staging Tables
-- =============================================

USE retail_analytics;

-- 1. Customers staging table

CREATE TABLE IF NOT EXISTS stg_customers (
    customer_key VARCHAR(50),
    gender VARCHAR(50),
    customer_name VARCHAR(255),
    city VARCHAR(255),
    state_code VARCHAR(50),
    state VARCHAR(255),
    zip_code VARCHAR(50),
    country VARCHAR(100),
    continent VARCHAR(100),
    birthday VARCHAR(50)
);

-- 2. Products staging table

CREATE TABLE IF NOT EXISTS stg_products (
    product_key VARCHAR(50),
    product_name VARCHAR(255),
    brand VARCHAR(100),
    color VARCHAR(100),
    unit_cost_usd VARCHAR(50),
    unit_price_usd VARCHAR(50),
    subcategory_key VARCHAR(50),
    subcategory VARCHAR(255),
    category_key VARCHAR(50),
    category VARCHAR(255)
);

-- 3. Stores staging table

CREATE TABLE IF NOT EXISTS stg_stores (
    store_key VARCHAR(50),
    country VARCHAR(100),
    state VARCHAR(255),
    square_meters VARCHAR(50),
    open_date VARCHAR(50)
);

-- 4. Exchange rates staging table

CREATE TABLE IF NOT EXISTS stg_exchange_rates (
    exchange_date VARCHAR(50),
    currency VARCHAR(10),
    exchange_rate VARCHAR(50)
);

-- 5. Sales staging table

CREATE TABLE IF NOT EXISTS stg_sales (
    order_number VARCHAR(50),
    line_item VARCHAR(50),
    order_date VARCHAR(50),
    delivery_date VARCHAR(50),
    customer_key VARCHAR(50),
    store_key VARCHAR(50),
    product_key VARCHAR(50),
    quantity VARCHAR(50),
    currency_code VARCHAR(10)
);

-- Verify all staging tables

SHOW TABLES;