-- Project: Global Electronics Retail Analytics
-- Milestone 3: Import Raw Data
-- Table 1: Customers

USE retail_analytics;

LOAD DATA LOCAL INFILE
'C:/Users/srush/Desktop/Retail-Sales-Analytics/dataset/raw/Customers.csv'
INTO TABLE stg_customers
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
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
);

SHOW WARNINGS;

-- Verify total records
SELECT COUNT(*) AS total_customers
FROM stg_customers;

-- Preview customer data
SELECT * FROM stg_customers
LIMIT 10;


-- =============================================
-- 2. Import Products
-- =============================================

LOAD DATA LOCAL INFILE
'C:/Users/srush/Desktop/Retail-Sales-Analytics/dataset/raw/Products.csv'
INTO TABLE stg_products
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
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
);

SHOW WARNINGS;

-- Verify total records
SELECT COUNT(*) AS total_products
FROM stg_products;

-- Preview product data
SELECT * FROM stg_products
LIMIT 10;


-- =============================================
-- 3. Import Stores
-- =============================================

LOAD DATA LOCAL INFILE
'C:/Users/srush/Desktop/Retail-Sales-Analytics/dataset/raw/Stores.csv'
INTO TABLE stg_stores
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    store_key,
    country,
    state,
    square_meters,
    open_date
);

SHOW WARNINGS;

-- Verify total records
SELECT COUNT(*) AS total_stores
FROM stg_stores;

-- Preview store data
SELECT * FROM stg_stores
LIMIT 10;


-- =============================================
-- 4. Import Exchange Rates
-- =============================================

LOAD DATA LOCAL INFILE
'C:/Users/srush/Desktop/Retail-Sales-Analytics/dataset/raw/Exchange_Rates.csv'
INTO TABLE stg_exchange_rates
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SHOW WARNINGS;

-- Verify total records
SELECT COUNT(*) AS total_exchange_rates
FROM stg_exchange_rates;

-- Preview exchange rate data
SELECT * FROM stg_exchange_rates
LIMIT 10;



-- =============================================
-- 5. Import Sales
-- =============================================

LOAD DATA LOCAL INFILE
'C:/Users/srush/Desktop/Retail-Sales-Analytics/dataset/raw/Sales.csv'
INTO TABLE stg_sales
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    order_number,
    line_item,
    order_date,
    delivery_date,
    customer_key,
    store_key,
    product_key,
    quantity,
    currency_code
);

SHOW WARNINGS;

-- Verify total records
SELECT COUNT(*) AS total_sales
FROM stg_sales;

-- Preview sales data
SELECT * FROM stg_sales
LIMIT 10;