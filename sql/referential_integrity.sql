USE retail_analytics;

-- 1. Check unmatched customer keys

SELECT COUNT(*) AS orphan_customer_records
FROM clean_sales AS s
LEFT JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
WHERE c.customer_key IS NULL;

-- 2. Check unmatched product keys

SELECT COUNT(*) AS orphan_product_records
FROM clean_sales AS s
LEFT JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE p.product_key IS NULL;

-- 3. Check unmatched store keys

SELECT COUNT(*) AS orphan_store_records
FROM clean_sales AS s
LEFT JOIN clean_stores AS st
    ON s.store_key = st.store_key
WHERE st.store_key IS NULL;
DESCRIBE clean_exchange_rates;

-- 4. Check unmatched exchange rates

SELECT COUNT(*) AS orphan_exchange_rate_records
FROM clean_sales AS s
LEFT JOIN clean_exchange_rates AS er
    ON s.order_date = er.exchange_date
    AND s.currency_code = er.currency
WHERE er.exchange_date IS NULL;

-- 5. Combined referential integrity validation

SELECT
    COUNT(*) AS total_sales_records,

    SUM(CASE WHEN c.customer_key IS NULL
        THEN 1 ELSE 0 END) AS orphan_customers,

    SUM(CASE WHEN p.product_key IS NULL
        THEN 1 ELSE 0 END) AS orphan_products,

    SUM(CASE WHEN st.store_key IS NULL
        THEN 1 ELSE 0 END) AS orphan_stores,

    SUM(CASE WHEN er.exchange_date IS NULL
        THEN 1 ELSE 0 END) AS orphan_exchange_rates

FROM clean_sales AS s

LEFT JOIN clean_customers AS c
    ON s.customer_key = c.customer_key

LEFT JOIN clean_products AS p
    ON s.product_key = p.product_key

LEFT JOIN clean_stores AS st
    ON s.store_key = st.store_key

LEFT JOIN clean_exchange_rates AS er
    ON s.order_date = er.exchange_date
    AND s.currency_code = er.currency;