-- =============================================
-- Project: Global Electronics Retail Analytics
-- Milestone 3: Database Validation
-- =============================================

USE retail_analytics;

-- 1. Validate record counts

SELECT 'Customers' AS table_name,
       COUNT(*) AS total_records
FROM stg_customers

UNION ALL

SELECT 'Products', COUNT(*)
FROM stg_products

UNION ALL

SELECT 'Stores', COUNT(*)
FROM stg_stores

UNION ALL

SELECT 'Exchange Rates', COUNT(*)
FROM stg_exchange_rates

UNION ALL

SELECT 'Sales', COUNT(*)
FROM stg_sales;

-- 2. Validate unique identifiers

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customer_key) AS unique_customers
FROM stg_customers;

SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_key) AS unique_products
FROM stg_products;

SELECT
    COUNT(*) AS total_stores,
    COUNT(DISTINCT store_key) AS unique_stores
FROM stg_stores;

SELECT
    COUNT(*) AS total_sales_records,
    COUNT(DISTINCT order_number) AS unique_orders,
    COUNT(DISTINCT order_number, line_item)
        AS unique_order_lines
FROM stg_sales;

-- 3. Check unmatched customer keys

SELECT COUNT(*) AS unmatched_customers
FROM stg_sales s
LEFT JOIN stg_customers c
    ON s.customer_key = c.customer_key
WHERE c.customer_key IS NULL;

-- 4. Check unmatched product keys

SELECT COUNT(*) AS unmatched_products
FROM stg_sales s
LEFT JOIN stg_products p
    ON s.product_key = p.product_key
WHERE p.product_key IS NULL;

-- 5. Check unmatched store keys

SELECT COUNT(*) AS unmatched_stores
FROM stg_sales s
LEFT JOIN stg_stores st
    ON s.store_key = st.store_key
WHERE st.store_key IS NULL;

-- 6. Check unmatched exchange rates

SELECT COUNT(*) AS unmatched_exchange_rates
FROM stg_sales s
LEFT JOIN stg_exchange_rates e
    ON s.order_date = e.exchange_date
    AND s.currency_code = e.currency
WHERE e.exchange_date IS NULL;


-- 7. Check duplicate exchange rate keys

SELECT
    exchange_date,
    currency,
    COUNT(*) AS duplicate_count
FROM stg_exchange_rates
GROUP BY exchange_date, currency
HAVING COUNT(*) > 1;