-- ==========================================
-- Project: Global Electronics Retail Analytics
-- Milestone 4: Data Cleaning and Transformation
-- Step 4.1: Data Quality Assessment
-- ==========================================

USE retail_analytics;

-- 1. Check missing values in customer data

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN customer_key IS NULL
        OR TRIM(customer_key) = ''
        THEN 1 ELSE 0 END) AS missing_customer_key,

    SUM(CASE WHEN customer_name IS NULL
        OR TRIM(customer_name) = ''
        THEN 1 ELSE 0 END) AS missing_name,

    SUM(CASE WHEN gender IS NULL
        OR TRIM(gender) = ''
        THEN 1 ELSE 0 END) AS missing_gender,

    SUM(CASE WHEN city IS NULL
        OR TRIM(city) = ''
        THEN 1 ELSE 0 END) AS missing_city,

    SUM(CASE WHEN state_code IS NULL
        OR TRIM(state_code) = ''
        THEN 1 ELSE 0 END) AS missing_state_code,

    SUM(CASE WHEN state IS NULL
        OR TRIM(state) = ''
        THEN 1 ELSE 0 END) AS missing_state,

    SUM(CASE WHEN zip_code IS NULL
        OR TRIM(zip_code) = ''
        THEN 1 ELSE 0 END) AS missing_zip_code,

    SUM(CASE WHEN country IS NULL
        OR TRIM(country) = ''
        THEN 1 ELSE 0 END) AS missing_country,

    SUM(CASE WHEN continent IS NULL
        OR TRIM(continent) = ''
        THEN 1 ELSE 0 END) AS missing_continent,

    SUM(CASE WHEN birthday IS NULL
        OR TRIM(birthday) = ''
        THEN 1 ELSE 0 END) AS missing_birthday

FROM stg_customers;

-- ==========================================
-- 2. Check missing values in product data
-- ==========================================

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN product_key IS NULL
        OR TRIM(product_key) = ''
        THEN 1 ELSE 0 END) AS missing_product_key,

    SUM(CASE WHEN product_name IS NULL
        OR TRIM(product_name) = ''
        THEN 1 ELSE 0 END) AS missing_product_name,

    SUM(CASE WHEN brand IS NULL
        OR TRIM(brand) = ''
        THEN 1 ELSE 0 END) AS missing_brand,

    SUM(CASE WHEN color IS NULL
        OR TRIM(color) = ''
        THEN 1 ELSE 0 END) AS missing_color,

    SUM(CASE WHEN unit_cost_usd IS NULL
        OR TRIM(unit_cost_usd) = ''
        THEN 1 ELSE 0 END) AS missing_unit_cost,

    SUM(CASE WHEN unit_price_usd IS NULL
        OR TRIM(unit_price_usd) = ''
        THEN 1 ELSE 0 END) AS missing_unit_price,

    SUM(CASE WHEN subcategory_key IS NULL
        OR TRIM(subcategory_key) = ''
        THEN 1 ELSE 0 END) AS missing_subcategory_key,

    SUM(CASE WHEN subcategory IS NULL
        OR TRIM(subcategory) = ''
        THEN 1 ELSE 0 END) AS missing_subcategory,

    SUM(CASE WHEN category_key IS NULL
        OR TRIM(category_key) = ''
        THEN 1 ELSE 0 END) AS missing_category_key,

    SUM(CASE WHEN category IS NULL
        OR TRIM(category) = ''
        THEN 1 ELSE 0 END) AS missing_category

FROM stg_products;

-- ==========================================
-- 3. Check missing values in store data
-- ==========================================

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN store_key IS NULL
        OR TRIM(store_key) = ''
        THEN 1 ELSE 0 END) AS missing_store_key,

    SUM(CASE WHEN country IS NULL
        OR TRIM(country) = ''
        THEN 1 ELSE 0 END) AS missing_country,

    SUM(CASE WHEN state IS NULL
        OR TRIM(state) = ''
        THEN 1 ELSE 0 END) AS missing_state,

    SUM(CASE WHEN square_meters IS NULL
        OR TRIM(square_meters) = ''
        THEN 1 ELSE 0 END) AS missing_square_meters,

    SUM(CASE WHEN open_date IS NULL
        OR TRIM(open_date) = ''
        THEN 1 ELSE 0 END) AS missing_open_date

FROM stg_stores;

-- ==========================================
-- Investigate missing store area
-- ==========================================

SELECT *
FROM stg_stores
WHERE square_meters IS NULL
   OR TRIM(square_meters) = '';


-- ==========================================
-- 4. Check missing values in exchange rates
-- ==========================================

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN exchange_date IS NULL
        OR TRIM(exchange_date) = ''
        THEN 1 ELSE 0 END) AS missing_exchange_date,

    SUM(CASE WHEN currency IS NULL
        OR TRIM(currency) = ''
        THEN 1 ELSE 0 END) AS missing_currency,

    SUM(CASE WHEN exchange_rate IS NULL
        OR TRIM(exchange_rate) = ''
        THEN 1 ELSE 0 END) AS missing_exchange_rate

FROM stg_exchange_rates;


-- ==========================================
-- 5. Check missing values in sales data
-- ==========================================

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN order_number IS NULL
        OR TRIM(order_number) = ''
        THEN 1 ELSE 0 END) AS missing_order_number,

    SUM(CASE WHEN line_item IS NULL
        OR TRIM(line_item) = ''
        THEN 1 ELSE 0 END) AS missing_line_item,

    SUM(CASE WHEN order_date IS NULL
        OR TRIM(order_date) = ''
        THEN 1 ELSE 0 END) AS missing_order_date,

    SUM(CASE WHEN delivery_date IS NULL
        OR TRIM(delivery_date) = ''
        THEN 1 ELSE 0 END) AS missing_delivery_date,

    SUM(CASE WHEN customer_key IS NULL
        OR TRIM(customer_key) = ''
        THEN 1 ELSE 0 END) AS missing_customer_key,

    SUM(CASE WHEN store_key IS NULL
        OR TRIM(store_key) = ''
        THEN 1 ELSE 0 END) AS missing_store_key,

    SUM(CASE WHEN product_key IS NULL
        OR TRIM(product_key) = ''
        THEN 1 ELSE 0 END) AS missing_product_key,

    SUM(CASE WHEN quantity IS NULL
        OR TRIM(quantity) = ''
        THEN 1 ELSE 0 END) AS missing_quantity,

    SUM(CASE WHEN currency_code IS NULL
        OR TRIM(currency_code) = ''
        THEN 1 ELSE 0 END) AS missing_currency_code

FROM stg_sales;

-- ==========================================
-- Investigate missing delivery dates
-- by sales channel
-- ==========================================

SELECT
    CASE
        WHEN store_key = '0' THEN 'Online'
        ELSE 'Physical Store'
    END AS sales_channel,

    COUNT(*) AS total_sales_records,

    SUM(CASE WHEN delivery_date IS NULL
        OR TRIM(delivery_date) = ''
        THEN 1 ELSE 0 END) AS missing_delivery_dates,

    SUM(CASE WHEN delivery_date IS NOT NULL
        AND TRIM(delivery_date) <> ''
        THEN 1 ELSE 0 END) AS available_delivery_dates

FROM stg_sales

GROUP BY sales_channel;

-- ==========================================
-- STEP 4.2: DATA FORMAT AND VALIDITY
-- ==========================================

-- 1. Check invalid customer keys

SELECT COUNT(*) AS invalid_customer_keys
FROM stg_customers
WHERE TRIM(customer_key) NOT REGEXP '^[0-9]+$';


-- 2. Check distinct gender values

SELECT
    gender,
    COUNT(*) AS total_customers
FROM stg_customers
GROUP BY gender;


-- 3. Check birthday format

SELECT COUNT(*) AS invalid_birthday_format
FROM stg_customers
WHERE TRIM(birthday)
    NOT REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$';


-- 4. Check leading and trailing spaces

SELECT
    SUM(customer_name <> TRIM(customer_name)
        COLLATE utf8mb4_bin) AS name_whitespace,

    SUM(city <> TRIM(city)
        COLLATE utf8mb4_bin) AS city_whitespace,

    SUM(country <> TRIM(country)
        COLLATE utf8mb4_bin) AS country_whitespace

FROM stg_customers;


-- ============================================
-- STEP 4.2.2: PRODUCT DATA VALIDITY ASSESSMENT
-- ============================================

USE retail_analytics;

-- 1. Check invalid product keys

SELECT COUNT(*) AS invalid_product_keys
FROM stg_products
WHERE TRIM(product_key) NOT REGEXP '^[0-9]+$';


-- 2. Check invalid cost and price formats

SELECT
    SUM(CASE
        WHEN REPLACE(REPLACE(TRIM(unit_cost_usd),
        '$', ''), ',', '')
        NOT REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN 1 ELSE 0
    END) AS invalid_unit_cost,

    SUM(CASE
        WHEN REPLACE(REPLACE(TRIM(unit_price_usd),
        '$', ''), ',', '')
        NOT REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN 1 ELSE 0
    END) AS invalid_unit_price

FROM stg_products;


-- 3. Check negative or zero cost and price

SELECT
    SUM(CASE
        WHEN CAST(REPLACE(REPLACE(unit_cost_usd,
        '$', ''), ',', '') AS DECIMAL(12,2)) <= 0
        THEN 1 ELSE 0
    END) AS non_positive_cost,

    SUM(CASE
        WHEN CAST(REPLACE(REPLACE(unit_price_usd,
        '$', ''), ',', '') AS DECIMAL(12,2)) <= 0
        THEN 1 ELSE 0
    END) AS non_positive_price

FROM stg_products;


-- 4. Check products priced below cost

SELECT COUNT(*) AS products_below_cost
FROM stg_products
WHERE
    CAST(REPLACE(REPLACE(unit_price_usd,
    '$', ''), ',', '') AS DECIMAL(12,2))
    <
    CAST(REPLACE(REPLACE(unit_cost_usd,
    '$', ''), ',', '') AS DECIMAL(12,2));


-- 5. Check unnecessary whitespace

SELECT
    SUM(CASE WHEN LENGTH(product_name)
        <> LENGTH(TRIM(product_name))
        THEN 1 ELSE 0 END) AS name_whitespace,

    SUM(CASE WHEN LENGTH(brand)
        <> LENGTH(TRIM(brand))
        THEN 1 ELSE 0 END) AS brand_whitespace,

    SUM(CASE WHEN LENGTH(category)
        <> LENGTH(TRIM(category))
        THEN 1 ELSE 0 END) AS category_whitespace,

    SUM(CASE WHEN LENGTH(subcategory)
        <> LENGTH(TRIM(subcategory))
        THEN 1 ELSE 0 END) AS subcategory_whitespace

FROM stg_products;


-- ============================================
-- STEP 4.2.3: STORE DATA VALIDITY ASSESSMENT
-- ============================================

USE retail_analytics;

-- 1. Check invalid store keys

SELECT COUNT(*) AS invalid_store_keys
FROM stg_stores
WHERE TRIM(store_key) NOT REGEXP '^[0-9]+$';


-- 2. Check invalid square meter formats

SELECT COUNT(*) AS invalid_square_meters
FROM stg_stores
WHERE square_meters IS NOT NULL
AND TRIM(square_meters) <> ''
AND TRIM(square_meters)
    NOT REGEXP '^[0-9]+([.][0-9]+)?$';


-- 3. Check non-positive store sizes

SELECT COUNT(*) AS non_positive_store_sizes
FROM stg_stores
WHERE square_meters IS NOT NULL
AND TRIM(square_meters) <> ''
AND TRIM(square_meters)
    REGEXP '^[0-9]+([.][0-9]+)?$'
AND CAST(square_meters AS DECIMAL(12,2)) <= 0;


-- 4. Check invalid store opening date formats

SELECT COUNT(*) AS invalid_open_date_format
FROM stg_stores
WHERE TRIM(open_date)
    NOT REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$';


-- 5. Check unnecessary whitespace

SELECT
    SUM(CASE
        WHEN LENGTH(country) <> LENGTH(TRIM(country))
        THEN 1 ELSE 0
    END) AS country_whitespace,

    SUM(CASE
        WHEN LENGTH(state) <> LENGTH(TRIM(state))
        THEN 1 ELSE 0
    END) AS state_whitespace

FROM stg_stores;


-- 6. Verify online store information

SELECT *
FROM stg_stores
WHERE TRIM(store_key) = '0';


-- ============================================
-- STEP 4.2.4: EXCHANGE RATE DATA VALIDITY
-- ============================================

USE retail_analytics;


-- 1. Check invalid exchange date formats

SELECT COUNT(*) AS invalid_exchange_date_format
FROM stg_exchange_rates
WHERE TRIM(exchange_date)
    NOT REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$';


-- 2. Check distinct currency codes

SELECT
    currency,
    COUNT(*) AS total_records
FROM stg_exchange_rates
GROUP BY currency
ORDER BY currency;


-- 3. Check invalid currency codes

SELECT COUNT(*) AS invalid_currency_codes
FROM stg_exchange_rates
WHERE TRIM(currency)
    NOT IN ('USD', 'CAD', 'AUD', 'EUR', 'GBP');


-- 4. Check invalid exchange rate formats

SELECT COUNT(*) AS invalid_exchange_rate_format
FROM stg_exchange_rates
WHERE TRIM(exchange_rate)
    NOT REGEXP '^[0-9]+([.][0-9]+)?$';


-- 5. Check zero or negative exchange rates

SELECT COUNT(*) AS non_positive_exchange_rates
FROM stg_exchange_rates
WHERE TRIM(exchange_rate)
    REGEXP '^-?[0-9]+([.][0-9]+)?$'
AND CAST(exchange_rate AS DECIMAL(18,8)) <= 0;


-- 6. Verify USD exchange rate consistency

SELECT COUNT(*) AS incorrect_usd_rates
FROM stg_exchange_rates
WHERE TRIM(currency) = 'USD'
AND CAST(exchange_rate AS DECIMAL(18,8)) <> 1;


-- 7. Check unnecessary whitespace

SELECT
    SUM(CASE
        WHEN LENGTH(currency) <> LENGTH(TRIM(currency))
        THEN 1 ELSE 0
    END) AS currency_whitespace,

    SUM(CASE
        WHEN LENGTH(exchange_date)
        <> LENGTH(TRIM(exchange_date))
        THEN 1 ELSE 0
    END) AS date_whitespace,

    SUM(CASE
        WHEN LENGTH(exchange_rate)
        <> LENGTH(TRIM(exchange_rate))
        THEN 1 ELSE 0
    END) AS rate_whitespace

FROM stg_exchange_rates;


-- ============================================
-- STEP 4.2.5: SALES DATA VALIDITY
-- ============================================

USE retail_analytics;


-- 1. Check invalid numeric key formats

SELECT
    SUM(CASE WHEN TRIM(order_number)
        NOT REGEXP '^[0-9]+$'
        THEN 1 ELSE 0 END) AS invalid_order_numbers,

    SUM(CASE WHEN TRIM(line_item)
        NOT REGEXP '^[0-9]+$'
        THEN 1 ELSE 0 END) AS invalid_line_items,

    SUM(CASE WHEN TRIM(customer_key)
        NOT REGEXP '^[0-9]+$'
        THEN 1 ELSE 0 END) AS invalid_customer_keys,

    SUM(CASE WHEN TRIM(store_key)
        NOT REGEXP '^[0-9]+$'
        THEN 1 ELSE 0 END) AS invalid_store_keys,

    SUM(CASE WHEN TRIM(product_key)
        NOT REGEXP '^[0-9]+$'
        THEN 1 ELSE 0 END) AS invalid_product_keys

FROM stg_sales;


-- 2. Check invalid quantity formats

SELECT COUNT(*) AS invalid_quantity_format
FROM stg_sales
WHERE TRIM(quantity)
    NOT REGEXP '^[0-9]+$';


-- 3. Check zero or negative quantities

SELECT COUNT(*) AS non_positive_quantities
FROM stg_sales
WHERE TRIM(quantity)
    REGEXP '^-?[0-9]+$'
AND CAST(quantity AS SIGNED) <= 0;


-- 4. Check invalid order date formats

SELECT COUNT(*) AS invalid_order_date_format
FROM stg_sales
WHERE TRIM(order_date)
    NOT REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$';


-- 5. Check invalid delivery date formats

SELECT COUNT(*) AS invalid_delivery_date_format
FROM stg_sales
WHERE delivery_date IS NOT NULL
AND TRIM(delivery_date) <> ''
AND TRIM(delivery_date)
    NOT REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$';


-- 6. Check invalid currency codes

SELECT COUNT(*) AS invalid_currency_codes
FROM stg_sales
WHERE TRIM(currency_code)
    NOT IN ('USD', 'CAD', 'AUD', 'EUR', 'GBP');


-- 7. Check delivery dates before order dates

SELECT COUNT(*) AS invalid_delivery_sequence
FROM stg_sales
WHERE delivery_date IS NOT NULL
AND TRIM(delivery_date) <> ''
AND STR_TO_DATE(delivery_date, '%m/%d/%Y')
    < STR_TO_DATE(order_date, '%m/%d/%Y');


-- 8. Check sales date range

SELECT
    MIN(STR_TO_DATE(order_date, '%m/%d/%Y'))
        AS earliest_order_date,

    MAX(STR_TO_DATE(order_date, '%m/%d/%Y'))
        AS latest_order_date

FROM stg_sales;


-- 9. Check quantity distribution

SELECT
    MIN(CAST(quantity AS SIGNED)) AS minimum_quantity,
    MAX(CAST(quantity AS SIGNED)) AS maximum_quantity,
    SUM(CAST(quantity AS SIGNED)) AS total_units_sold
FROM stg_sales;


-- 10. Check unnecessary whitespace

SELECT
    SUM(CASE
        WHEN LENGTH(currency_code)
        <> LENGTH(TRIM(currency_code))
        THEN 1 ELSE 0 END) AS currency_whitespace,

    SUM(CASE
        WHEN LENGTH(order_date)
        <> LENGTH(TRIM(order_date))
        THEN 1 ELSE 0 END) AS order_date_whitespace,

    SUM(CASE
        WHEN LENGTH(delivery_date)
        <> LENGTH(TRIM(delivery_date))
        THEN 1 ELSE 0 END) AS delivery_date_whitespace

FROM stg_sales;