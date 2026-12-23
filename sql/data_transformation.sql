-- ============================================
-- Retail Sales Analytics
-- Step 4.3: Data Cleaning and Transformation
-- ============================================

USE retail_analytics;

-- ============================================
-- 1. Customer Data Transformation
-- ============================================

-- 1.1 Inspect birthday format

SELECT
    birthday
FROM stg_customers
LIMIT 15;


-- 1.2 Inspect customer key range

SELECT
    MIN(CAST(customer_key AS UNSIGNED))
        AS minimum_customer_key,
    MAX(CAST(customer_key AS UNSIGNED))
        AS maximum_customer_key
FROM stg_customers;


-- 1.3 Check duplicate keys after conversion

SELECT
    CAST(customer_key AS UNSIGNED) AS customer_id,
    COUNT(*) AS duplicate_count
FROM stg_customers
GROUP BY CAST(customer_key AS UNSIGNED)
HAVING COUNT(*) > 1;

-- 1.4 Validate customer birthday dates

SELECT COUNT(*) AS invalid_birthday_dates
FROM stg_customers
WHERE
    CAST(SUBSTRING_INDEX(birthday, '/', 1)
        AS UNSIGNED) NOT BETWEEN 1 AND 12
    OR
    CAST(SUBSTRING_INDEX(birthday, '/', -1)
        AS UNSIGNED) NOT BETWEEN 1000 AND 9999
    OR
    CAST(SUBSTRING_INDEX(
        SUBSTRING_INDEX(birthday, '/', 2), '/', -1
    ) AS UNSIGNED) NOT BETWEEN 1 AND
        DAY(LAST_DAY(STR_TO_DATE(
            CONCAT(
                SUBSTRING_INDEX(birthday, '/', 1),
                '/1/',
                SUBSTRING_INDEX(birthday, '/', -1)
            ),
            '%m/%d/%Y'
        )));

-- 1.5 Create clean customer table

CREATE TABLE clean_customers (
    customer_key INT PRIMARY KEY,
    gender VARCHAR(50) NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    state_code VARCHAR(50) NOT NULL,
    state VARCHAR(255) NOT NULL,
    zip_code VARCHAR(50) NOT NULL,
    country VARCHAR(100) NOT NULL,
    continent VARCHAR(100) NOT NULL,
    birthday DATE NOT NULL
);

-- 1.6 Insert transformed customer records

INSERT INTO clean_customers (
    customer_key,
    gender,
    customer_name,
    city,
    state_code,
    state,
    zip_code,
    country,
    continent,
    birthday
)
SELECT
    CAST(TRIM(customer_key) AS UNSIGNED),
    TRIM(gender),
    TRIM(customer_name),
    TRIM(city),
    TRIM(state_code),
    TRIM(state),
    TRIM(zip_code),
    TRIM(country),
    TRIM(continent),
    STR_TO_DATE(TRIM(birthday), '%m/%d/%Y')
FROM stg_customers;

-- 1.8 Verify transformed data types

DESCRIBE clean_customers;

-- 1.9 Preview clean customer records

SELECT *
FROM clean_customers
LIMIT 10;



-- ============================================
-- 2. Product Data Transformation
-- ============================================

-- 2.1 Inspect product cost and price formats

SELECT
    product_key,
    unit_cost_usd,
    unit_price_usd
FROM stg_products
LIMIT 15;

-- 2.2 Inspect product key range

SELECT
    MIN(CAST(product_key AS UNSIGNED))
        AS minimum_product_key,
    MAX(CAST(product_key AS UNSIGNED))
        AS maximum_product_key
FROM stg_products;

-- 2.3 Check duplicate converted product keys

SELECT
    CAST(product_key AS UNSIGNED) AS product_id,
    COUNT(*) AS duplicate_count
FROM stg_products
GROUP BY CAST(product_key AS UNSIGNED)
HAVING COUNT(*) > 1;

-- 2.4 Inspect category and subcategory keys

SELECT DISTINCT
    category_key,
    category,
    subcategory_key,
    subcategory
FROM stg_products
ORDER BY category_key, subcategory_key;

-- 2.5 Validate category and subcategory keys

SELECT
    SUM(
        CASE
            WHEN TRIM(category_key)
                NOT REGEXP '^[0-9]+$'
            THEN 1 ELSE 0
        END
    ) AS invalid_category_keys,

    SUM(
        CASE
            WHEN TRIM(subcategory_key)
                NOT REGEXP '^[0-9]+$'
            THEN 1 ELSE 0
        END
    ) AS invalid_subcategory_keys

FROM stg_products;

-- 2.6 Validate monetary conversion

SELECT
    SUM(
        CASE WHEN
            REPLACE(REPLACE(TRIM(unit_cost_usd), '$', ''), ',', '')
            NOT REGEXP '^[0-9]{1,10}([.][0-9]{1,2})?$'
        THEN 1 ELSE 0 END
    ) AS invalid_cost_conversion,

    SUM(
        CASE WHEN
            REPLACE(REPLACE(TRIM(unit_price_usd), '$', ''), ',', '')
            NOT REGEXP '^[0-9]{1,10}([.][0-9]{1,2})?$'
        THEN 1 ELSE 0 END
    ) AS invalid_price_conversion

FROM stg_products;

-- 2.7 Create clean product table

CREATE TABLE clean_products (
    product_key INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    color VARCHAR(100) NOT NULL,
    unit_cost_usd DECIMAL(12,2) NOT NULL,
    unit_price_usd DECIMAL(12,2) NOT NULL,
    subcategory_key VARCHAR(50) NOT NULL,
    subcategory VARCHAR(255) NOT NULL,
    category_key VARCHAR(50) NOT NULL,
    category VARCHAR(255) NOT NULL
);

-- 2.8 Insert transformed product records

INSERT INTO clean_products (
    product_key,
    product_name,
    brand,
    color,
    unit_cost_usd,
    unit_price_usd,
    subcategory_key,
    subcategory,
    category_key,
    category
)
SELECT
    CAST(TRIM(product_key) AS UNSIGNED),
    TRIM(product_name),
    TRIM(brand),
    TRIM(color),

    CAST(
        REPLACE(
            REPLACE(TRIM(unit_cost_usd), '$', ''),
            ',', ''
        ) AS DECIMAL(12,2)
    ),

    CAST(
        REPLACE(
            REPLACE(TRIM(unit_price_usd), '$', ''),
            ',', ''
        ) AS DECIMAL(12,2)
    ),

    TRIM(subcategory_key),
    TRIM(subcategory),
    TRIM(category_key),
    TRIM(category)

FROM stg_products;

-- 2.9 Compare staging and clean record counts

SELECT
    (SELECT COUNT(*) FROM stg_products)
        AS staging_records,

    (SELECT COUNT(*) FROM clean_products)
        AS clean_records,

    (SELECT COUNT(DISTINCT product_key)
        FROM clean_products)
        AS unique_products;

-- 2.10 Validate product cost and price

SELECT
    SUM(CASE WHEN unit_cost_usd <= 0
        THEN 1 ELSE 0 END)
        AS non_positive_cost,

    SUM(CASE WHEN unit_price_usd <= 0
        THEN 1 ELSE 0 END)
        AS non_positive_price,

    SUM(CASE WHEN unit_price_usd < unit_cost_usd
        THEN 1 ELSE 0 END)
        AS products_below_cost

FROM clean_products;

-- 2.11 Verify transformed data types

DESCRIBE clean_products;

-- 2.12 Preview clean product records

SELECT *
FROM clean_products
LIMIT 10;

-- =====================================================
-- 3. STORE DATA TRANSFORMATION
-- =====================================================

-- 3.1 Inspect store size and date formats

SELECT
    store_key,
    square_meters,
    open_date
FROM stg_stores
LIMIT 15;

-- 3.2 Check store key range

SELECT
    MIN(CAST(TRIM(store_key) AS UNSIGNED))
        AS minimum_store_key,

    MAX(CAST(TRIM(store_key) AS UNSIGNED))
        AS maximum_store_key

FROM stg_stores;


-- 3.3 Check duplicate keys after conversion

SELECT
    CAST(TRIM(store_key) AS UNSIGNED)
        AS store_id,

    COUNT(*) AS duplicate_count

FROM stg_stores

GROUP BY CAST(TRIM(store_key) AS UNSIGNED)

HAVING COUNT(*) > 1;

-- 3.4 Validate store size conversion

SELECT COUNT(*) AS invalid_size_conversion

FROM stg_stores

WHERE square_meters IS NOT NULL

    AND TRIM(square_meters) <> ''

    AND TRIM(square_meters)
        NOT REGEXP '^[0-9]{1,10}$';

-- 3.5 Check store size range

SELECT
    MIN(CAST(TRIM(square_meters) AS UNSIGNED))
        AS minimum_store_size,

    MAX(CAST(TRIM(square_meters) AS UNSIGNED))
        AS maximum_store_size

FROM stg_stores

WHERE square_meters IS NOT NULL

    AND TRIM(square_meters) <> '';

-- 3.6 Verify missing store sizes

SELECT
    store_key,
    country,
    state,
    square_meters,
    open_date

FROM stg_stores

WHERE square_meters IS NULL

    OR TRIM(square_meters) = '';

-- 3.7 Create clean stores table

CREATE TABLE clean_stores (
    store_key INT PRIMARY KEY,
    country VARCHAR(100) NOT NULL,
    state VARCHAR(255) NOT NULL,
    square_meters INT NULL,
    open_date DATE NOT NULL
);

-- 3.8 Insert transformed store data

INSERT INTO clean_stores (
    store_key,
    country,
    state,
    square_meters,
    open_date
)

SELECT
    CAST(TRIM(store_key) AS UNSIGNED),

    TRIM(country),

    TRIM(state),

    CAST(
        NULLIF(TRIM(square_meters), '')
        AS UNSIGNED
    ),

    STR_TO_DATE(TRIM(open_date), '%m/%d/%Y')

FROM stg_stores;

-- 3.9 Verify record counts

SELECT
    (SELECT COUNT(*)
     FROM stg_stores) AS staging_records,

    (SELECT COUNT(*)
     FROM clean_stores) AS clean_records,

    (SELECT COUNT(DISTINCT store_key)
     FROM clean_stores) AS unique_stores;
    
-- 3.10 Validate store sizes

SELECT
    SUM(CASE
        WHEN square_meters IS NULL
        THEN 1 ELSE 0
    END) AS missing_store_sizes,

    SUM(CASE
        WHEN square_meters <= 0
        THEN 1 ELSE 0
    END) AS non_positive_store_sizes,

    SUM(CASE
        WHEN store_key <> 0
        AND square_meters IS NULL
        THEN 1 ELSE 0
    END) AS missing_physical_store_sizes

FROM clean_stores;

-- 3.11 Verify online store record

SELECT *
FROM clean_stores
WHERE store_key = 0;
-- 3.12 Verify table structure

DESCRIBE clean_stores;

-- 3.13 Preview transformed records

SELECT *
FROM clean_stores
ORDER BY store_key
LIMIT 10;


-- =====================================================
-- 4. EXCHANGE RATE DATA TRANSFORMATION
-- =====================================================

-- 4.1 Inspect original exchange rate formats

SELECT
    exchange_date,
    currency,
    exchange_rate
FROM stg_exchange_rates
LIMIT 15;

-- 4.2 Check exchange rate decimal precision

SELECT
    MAX(
        CASE
            WHEN TRIM(exchange_rate) LIKE '%.%'
            THEN LENGTH(
                SUBSTRING_INDEX(
                    TRIM(exchange_rate), '.', -1
                )
            )
            ELSE 0
        END
    ) AS maximum_decimal_places

FROM stg_exchange_rates;

-- 4.3 Check exchange rate range

SELECT
    MIN(CAST(TRIM(exchange_rate) AS DECIMAL(30,15)))
        AS minimum_exchange_rate,

    MAX(CAST(TRIM(exchange_rate) AS DECIMAL(30,15)))
        AS maximum_exchange_rate

FROM stg_exchange_rates;

-- 4.4 Check duplicate composite keys after conversion

SELECT
    STR_TO_DATE(
        TRIM(exchange_date), '%m/%d/%Y'
    ) AS converted_date,

    UPPER(TRIM(currency)) AS currency_code,

    COUNT(*) AS duplicate_count

FROM stg_exchange_rates

GROUP BY
    STR_TO_DATE(
        TRIM(exchange_date), '%m/%d/%Y'
    ),
    UPPER(TRIM(currency))

HAVING COUNT(*) > 1;

-- 4.5 Validate exchange date conversion

SELECT
    COUNT(*) AS invalid_date_conversion

FROM stg_exchange_rates

WHERE STR_TO_DATE(
    TRIM(exchange_date), '%m/%d/%Y'
) IS NULL;
-- 4.6 Check exchange date range

SELECT
    MIN(
        STR_TO_DATE(
            TRIM(exchange_date), '%m/%d/%Y'
        )
    ) AS earliest_exchange_date,

    MAX(
        STR_TO_DATE(
            TRIM(exchange_date), '%m/%d/%Y'
        )
    ) AS latest_exchange_date,

    COUNT(
        DISTINCT STR_TO_DATE(
            TRIM(exchange_date), '%m/%d/%Y'
        )
    ) AS unique_exchange_dates

FROM stg_exchange_rates;

-- 4.7 Check daily currency coverage

SELECT
    STR_TO_DATE(
        TRIM(exchange_date), '%m/%d/%Y'
    ) AS converted_date,

    COUNT(DISTINCT UPPER(TRIM(currency)))
        AS currency_count

FROM stg_exchange_rates

GROUP BY
    STR_TO_DATE(
        TRIM(exchange_date), '%m/%d/%Y'
    )

HAVING COUNT(DISTINCT UPPER(TRIM(currency))) <> 5;

-- 4.8 Create clean exchange rates table

CREATE TABLE clean_exchange_rates (

    exchange_date DATE NOT NULL,

    currency CHAR(3) NOT NULL,

    exchange_rate DECIMAL(12,6) NOT NULL,

    PRIMARY KEY (exchange_date, currency)

);

-- 4.9 Transform and insert exchange rate records

INSERT INTO clean_exchange_rates (
    exchange_date,
    currency,
    exchange_rate
)

SELECT
    STR_TO_DATE(
        TRIM(exchange_date), '%m/%d/%Y'
    ),

    UPPER(TRIM(currency)),

    CAST(
        TRIM(exchange_rate) AS DECIMAL(12,6)
    )

FROM stg_exchange_rates;

-- 4.10 Validate record counts and uniqueness

SELECT

    (SELECT COUNT(*)
     FROM stg_exchange_rates)
        AS staging_records,

    (SELECT COUNT(*)
     FROM clean_exchange_rates)
        AS clean_records,

    (SELECT COUNT(DISTINCT exchange_date, currency)
     FROM clean_exchange_rates)
        AS unique_exchange_records;


-- 4.11 Validate exchange rate business rules

SELECT

    SUM(CASE
        WHEN exchange_rate <= 0
        THEN 1 ELSE 0
    END) AS non_positive_rates,

    SUM(CASE
        WHEN currency = 'USD'
        AND exchange_rate <> 1
        THEN 1 ELSE 0
    END) AS incorrect_usd_rates,

    SUM(CASE
        WHEN currency NOT IN (
            'AUD', 'CAD', 'EUR', 'GBP', 'USD'
        )
        THEN 1 ELSE 0
    END) AS invalid_currency_codes

FROM clean_exchange_rates;

-- 4.12 Validate currency distribution

SELECT
    currency,
    COUNT(*) AS total_records
FROM clean_exchange_rates
GROUP BY currency
ORDER BY currency;

-- 4.13 Validate date coverage

SELECT
    MIN(exchange_date) AS earliest_exchange_date,

    MAX(exchange_date) AS latest_exchange_date,

    COUNT(DISTINCT exchange_date)
        AS unique_exchange_dates,

    DATEDIFF(
        MAX(exchange_date),
        MIN(exchange_date)
    ) + 1 - COUNT(DISTINCT exchange_date)
        AS missing_calendar_dates

FROM clean_exchange_rates;

-- 4.14 Verify final table structure

DESCRIBE clean_exchange_rates;

-- 4.15 Preview transformed records

SELECT *
FROM clean_exchange_rates
ORDER BY exchange_date, currency
LIMIT 10;

USE retail_analytics;
SELECT *
FROM stg_sales
LIMIT 10;

SELECT
    MIN(CAST(order_number AS UNSIGNED))
        AS minimum_order_number,
    MAX(CAST(order_number AS UNSIGNED))
        AS maximum_order_number,
    MIN(CAST(line_item AS UNSIGNED))
        AS minimum_line_item,
    MAX(CAST(line_item AS UNSIGNED))
        AS maximum_line_item,
    MIN(CAST(quantity AS UNSIGNED))
        AS minimum_quantity,
    MAX(CAST(quantity AS UNSIGNED))
        AS maximum_quantity
FROM stg_sales;

SELECT
    CAST(TRIM(order_number) AS UNSIGNED)
        AS order_id,
    CAST(TRIM(line_item) AS UNSIGNED)
        AS line_id,
    COUNT(*) AS duplicate_count
FROM stg_sales
GROUP BY
    CAST(TRIM(order_number) AS UNSIGNED),
    CAST(TRIM(line_item) AS UNSIGNED)
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_sales_records,
    SUM(CASE
        WHEN delivery_date IS NULL
        OR TRIM(delivery_date) = ''
        THEN 1 ELSE 0
    END) AS missing_delivery_dates,
    SUM(CASE
        WHEN delivery_date IS NOT NULL
        AND TRIM(delivery_date) <> ''
        THEN 1 ELSE 0
    END) AS available_delivery_dates
FROM stg_sales;

SELECT
    CASE
        WHEN TRIM(store_key) = '0'
        THEN 'Online'
        ELSE 'Physical Store'
    END AS sales_channel,

    COUNT(*) AS total_records,

    SUM(CASE
        WHEN delivery_date IS NULL
        OR TRIM(delivery_date) = ''
        THEN 1 ELSE 0
    END) AS missing_delivery_dates

FROM stg_sales
GROUP BY sales_channel;

SELECT
    order_date,
    delivery_date
FROM stg_sales
WHERE delivery_date IS NOT NULL
AND TRIM(delivery_date) <> ''
LIMIT 15;


USE retail_analytics;

CREATE TABLE clean_sales (
    order_number INT NOT NULL,
    line_item INT NOT NULL,
    order_date DATE NOT NULL,
    delivery_date DATE NULL,
    customer_key INT NOT NULL,
    store_key INT NOT NULL,
    product_key INT NOT NULL,
    quantity INT NOT NULL,
    currency_code VARCHAR(10) NOT NULL,

    PRIMARY KEY (order_number, line_item)
);
INSERT INTO clean_sales (
    order_number,
    line_item,
    order_date,
    delivery_date,
    customer_key,
    store_key,
    product_key,
    quantity,
    currency_code
)
SELECT
    CAST(TRIM(order_number) AS UNSIGNED),
    CAST(TRIM(line_item) AS UNSIGNED),
    STR_TO_DATE(TRIM(order_date), '%m/%d/%Y'),
    STR_TO_DATE(
        NULLIF(TRIM(delivery_date), ''),
        '%m/%d/%Y'
    ),
    CAST(TRIM(customer_key) AS UNSIGNED),
    CAST(TRIM(store_key) AS UNSIGNED),
    CAST(TRIM(product_key) AS UNSIGNED),
    CAST(TRIM(quantity) AS UNSIGNED),
    UPPER(TRIM(currency_code))
FROM stg_sales;
SELECT
    (SELECT COUNT(*) FROM stg_sales)
        AS staging_records,
    (SELECT COUNT(*) FROM clean_sales)
        AS clean_records,
    (SELECT COUNT(DISTINCT order_number, line_item)
     FROM clean_sales)
        AS unique_sales_records;
SELECT
    SUM(CASE WHEN delivery_date IS NULL
        THEN 1 ELSE 0 END) AS missing_delivery_dates,

    SUM(CASE WHEN store_key = 0
        AND delivery_date IS NULL
        THEN 1 ELSE 0 END) AS missing_online_delivery_dates,

    SUM(CASE WHEN delivery_date < order_date
        THEN 1 ELSE 0 END) AS invalid_delivery_sequence

FROM clean_sales;
SELECT
    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,
    SUM(quantity) AS total_units_sold
FROM clean_sales;

DESCRIBE clean_sales;
SELECT *
FROM clean_sales
LIMIT 10;