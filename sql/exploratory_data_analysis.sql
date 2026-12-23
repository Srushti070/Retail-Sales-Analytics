USE retail_analytics;

-- ============================================
-- RETAIL SALES ANALYTICS
-- Exploratory Data Analysis (EDA)
-- ============================================

-- SECTION 1: SALES TREND ANALYSIS

-- 1.1 Dataset Date Range

SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM clean_sales;


-- 1.2 Yearly Sales Performance

SELECT
    YEAR(s.order_date) AS sales_year,
    COUNT(DISTINCT s.order_number) AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY YEAR(s.order_date)
ORDER BY sales_year;


-- 1.3 Monthly Sales Performance

SELECT
    DATE_FORMAT(s.order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT s.order_number) AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY DATE_FORMAT(s.order_date, '%Y-%m')
ORDER BY sales_month;


-- 1.4 Quarterly Sales Performance

SELECT
    YEAR(s.order_date) AS sales_year,
    QUARTER(s.order_date) AS sales_quarter,
    COUNT(DISTINCT s.order_number) AS total_orders,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY
    YEAR(s.order_date),
    QUARTER(s.order_date)
ORDER BY sales_year, sales_quarter;


-- 1.5 Top 5 Revenue-Generating Months

SELECT
    DATE_FORMAT(s.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY DATE_FORMAT(s.order_date, '%Y-%m')
ORDER BY revenue_usd DESC
LIMIT 5;

-- ============================================
-- SECTION 2: PRODUCT AND CATEGORY ANALYSIS
-- ============================================

-- 2.1 Category-wise Sales Performance

SELECT
    p.category,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.category
ORDER BY revenue_usd DESC;


-- 2.2 Subcategory-wise Sales Performance

SELECT
    p.category,
    p.subcategory,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.category, p.subcategory
ORDER BY revenue_usd DESC;


-- 2.3 Top 10 Products by Revenue

SELECT
    p.product_key,
    p.product_name,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.product_key, p.product_name
ORDER BY revenue_usd DESC
LIMIT 10;


-- 2.4 Top 10 Products by Units Sold

SELECT
    p.product_key,
    p.product_name,
    SUM(s.quantity) AS units_sold
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.product_key, p.product_name
ORDER BY units_sold DESC
LIMIT 10;


-- 2.5 Brand-wise Sales Performance

SELECT
    p.brand,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.brand
ORDER BY revenue_usd DESC;


-- 2.6 Category-wise Profit Margin

SELECT
    p.category,
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd))
        / NULLIF(SUM(s.quantity * p.unit_price_usd), 0)
        * 100, 2
    ) AS profit_margin_percentage
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.category
ORDER BY profit_margin_percentage DESC;


-- 2.7 Products Without Any Sales

SELECT
    p.product_key,
    p.product_name,
    p.category,
    p.brand
FROM clean_products AS p
LEFT JOIN clean_sales AS s
    ON p.product_key = s.product_key
WHERE s.product_key IS NULL
ORDER BY p.product_key;

-- ============================================
-- SECTION 3: CUSTOMER ANALYSIS
-- ============================================

-- 3.1 Customer Base Overview

SELECT
    (SELECT COUNT(*) FROM clean_customers)
        AS total_registered_customers,
    COUNT(DISTINCT customer_key)
        AS purchasing_customers,
    (SELECT COUNT(*) FROM clean_customers)
        - COUNT(DISTINCT customer_key)
        AS non_purchasing_customers
FROM clean_sales;


-- 3.2 Gender-wise Customer Distribution

SELECT
    gender,
    COUNT(*) AS total_customers
FROM clean_customers
GROUP BY gender
ORDER BY total_customers DESC;


-- 3.3 Gender-wise Sales Performance

SELECT
    c.gender,
    COUNT(DISTINCT s.customer_key)
        AS purchasing_customers,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.gender
ORDER BY revenue_usd DESC;


-- 3.4 Top 10 Customers by Revenue

SELECT
    c.customer_key,
    c.customer_name,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.customer_key, c.customer_name
ORDER BY revenue_usd DESC
LIMIT 10;


-- 3.5 New vs Repeat Purchasing Customers
-- Based on total orders in the dataset

SELECT
    CASE
        WHEN total_orders = 1
            THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM (
    SELECT
        customer_key,
        COUNT(DISTINCT order_number)
            AS total_orders
    FROM clean_sales
    GROUP BY customer_key
) AS customer_orders
GROUP BY customer_type;


-- 3.6 Repeat Customer Rate

SELECT
    COUNT(*) AS purchasing_customers,
    SUM(CASE WHEN total_orders > 1
        THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        SUM(CASE WHEN total_orders > 1
            THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_rate_percentage
FROM (
    SELECT
        customer_key,
        COUNT(DISTINCT order_number)
            AS total_orders
    FROM clean_sales
    GROUP BY customer_key
) AS customer_orders;


-- 3.7 Customer Age Group Analysis
-- Age calculated at the time of purchase

WITH customer_age_sales AS (
    SELECT
        s.customer_key,
        s.order_number,
        s.quantity,
        p.unit_price_usd,
        TIMESTAMPDIFF(
            YEAR, c.birthday, s.order_date
        ) AS customer_age
    FROM clean_sales AS s
    JOIN clean_customers AS c
        ON s.customer_key = c.customer_key
    JOIN clean_products AS p
        ON s.product_key = p.product_key
    WHERE c.birthday IS NOT NULL
),
age_groups AS (
    SELECT *,
        CASE
            WHEN customer_age < 0 THEN 'Unknown'
            WHEN customer_age < 18 THEN 'Under 18'
            WHEN customer_age <= 25 THEN '18-25'
            WHEN customer_age <= 35 THEN '26-35'
            WHEN customer_age <= 45 THEN '36-45'
            WHEN customer_age <= 55 THEN '46-55'
            WHEN customer_age <= 65 THEN '56-65'
            ELSE '65+'
        END AS age_group
    FROM customer_age_sales
)
SELECT
    age_group,
    COUNT(DISTINCT customer_key)
        AS purchasing_customers,
    COUNT(DISTINCT order_number)
        AS total_orders,
    ROUND(SUM(quantity * unit_price_usd), 2)
        AS revenue_usd
FROM age_groups
GROUP BY age_group
ORDER BY revenue_usd DESC;

-- ============================================
-- SECTION 4: GEOGRAPHICAL ANALYSIS
-- ============================================

-- 4.1 Country-wise Customer Distribution

SELECT
    country,
    COUNT(*) AS total_customers
FROM clean_customers
GROUP BY country
ORDER BY total_customers DESC;


-- 4.2 Country-wise Sales Performance

SELECT
    c.country,
    COUNT(DISTINCT s.customer_key)
        AS purchasing_customers,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.country
ORDER BY revenue_usd DESC;


-- 4.3 Continent-wise Sales Performance

SELECT
    c.continent,
    COUNT(DISTINCT s.customer_key)
        AS purchasing_customers,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.continent
ORDER BY revenue_usd DESC;


-- 4.4 Top 10 States by Revenue

SELECT
    c.country,
    c.state,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.country, c.state
ORDER BY revenue_usd DESC
LIMIT 10;


-- 4.5 Top 10 Cities by Revenue

SELECT
    c.country,
    c.state,
    c.city,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.country, c.state, c.city
ORDER BY revenue_usd DESC
LIMIT 10;


-- 4.6 Country-wise Profit Margin

SELECT
    c.country,
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd))
        * 100.0 /
        NULLIF(SUM(s.quantity * p.unit_price_usd), 0),
        2
    ) AS profit_margin_percentage
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY c.country
ORDER BY profit_margin_percentage DESC;


-- 4.7 Country-wise Revenue Contribution

WITH country_revenue AS (
    SELECT
        c.country,
        SUM(s.quantity * p.unit_price_usd)
            AS revenue_usd
    FROM clean_sales AS s
    JOIN clean_customers AS c
        ON s.customer_key = c.customer_key
    JOIN clean_products AS p
        ON s.product_key = p.product_key
    GROUP BY c.country
)
SELECT
    country,
    ROUND(revenue_usd, 2) AS revenue_usd,
    ROUND(
        revenue_usd * 100.0 /
        NULLIF(SUM(revenue_usd) OVER (), 0),
        2
    ) AS revenue_contribution_percentage
FROM country_revenue
ORDER BY revenue_usd DESC;

-- ============================================
-- SECTION 5: STORE PERFORMANCE ANALYSIS
-- ============================================

-- 5.1 Total Physical Stores

SELECT
    COUNT(*) AS total_physical_stores
FROM clean_stores
WHERE store_key <> 0;


-- 5.2 Country-wise Store Distribution

SELECT
    country,
    COUNT(*) AS total_stores
FROM clean_stores
WHERE store_key <> 0
GROUP BY country
ORDER BY total_stores DESC;


-- 5.3 Individual Store Performance

SELECT
    st.store_key,
    st.country,
    st.state,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_stores AS st
    ON s.store_key = st.store_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE st.store_key <> 0
GROUP BY st.store_key, st.country, st.state
ORDER BY revenue_usd DESC;


-- 5.4 Top 10 Physical Stores by Revenue

SELECT
    st.store_key,
    st.country,
    st.state,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_stores AS st
    ON s.store_key = st.store_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE st.store_key <> 0
GROUP BY st.store_key, st.country, st.state
ORDER BY revenue_usd DESC
LIMIT 10;


-- 5.5 Bottom 10 Physical Stores by Revenue

SELECT
    st.store_key,
    st.country,
    st.state,
    COALESCE(
        ROUND(SUM(s.quantity * p.unit_price_usd), 2),
        0
    ) AS revenue_usd
FROM clean_stores AS st
LEFT JOIN clean_sales AS s
    ON st.store_key = s.store_key
LEFT JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE st.store_key <> 0
GROUP BY st.store_key, st.country, st.state
ORDER BY revenue_usd ASC
LIMIT 10;


-- 5.6 Country-wise Physical Store Performance

SELECT
    st.country,
    COUNT(DISTINCT st.store_key) AS total_stores,
    COUNT(DISTINCT s.order_number) AS total_orders,
    COALESCE(SUM(s.quantity), 0) AS units_sold,
    COALESCE(
        ROUND(SUM(s.quantity * p.unit_price_usd), 2),
        0
    ) AS revenue_usd,
    COALESCE(
        ROUND(SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd)), 2),
        0
    ) AS gross_profit_usd
FROM clean_stores AS st
LEFT JOIN clean_sales AS s
    ON st.store_key = s.store_key
LEFT JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE st.store_key <> 0
GROUP BY st.country
ORDER BY revenue_usd DESC;


-- 5.7 Revenue per Square Meter

SELECT
    st.store_key,
    st.country,
    st.state,
    st.square_meters,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(
        SUM(s.quantity * p.unit_price_usd)
        / NULLIF(st.square_meters, 0),
        2
    ) AS revenue_per_square_meter
FROM clean_sales AS s
JOIN clean_stores AS st
    ON s.store_key = st.store_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE st.store_key <> 0
    AND st.square_meters > 0
GROUP BY
    st.store_key,
    st.country,
    st.state,
    st.square_meters
ORDER BY revenue_per_square_meter DESC;


-- 5.8 Physical Stores Without Sales

SELECT
    st.store_key,
    st.country,
    st.state
FROM clean_stores AS st
LEFT JOIN clean_sales AS s
    ON st.store_key = s.store_key
WHERE st.store_key <> 0
    AND s.store_key IS NULL
ORDER BY st.store_key;

-- ============================================
-- SECTION 6: ONLINE VS OFFLINE SALES ANALYSIS
-- ============================================

-- 6.1 Channel-wise Sales Performance

SELECT
    CASE
        WHEN s.store_key = 0 THEN 'Online'
        ELSE 'Offline'
    END AS sales_channel,
    COUNT(DISTINCT s.order_number) AS total_orders,
    COUNT(DISTINCT s.customer_key) AS total_customers,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY sales_channel;


-- 6.2 Channel-wise Revenue Contribution

WITH channel_revenue AS (
    SELECT
        CASE
            WHEN s.store_key = 0 THEN 'Online'
            ELSE 'Offline'
        END AS sales_channel,
        SUM(s.quantity * p.unit_price_usd)
            AS revenue_usd
    FROM clean_sales AS s
    JOIN clean_products AS p
        ON s.product_key = p.product_key
    GROUP BY sales_channel
)
SELECT
    sales_channel,
    ROUND(revenue_usd, 2) AS revenue_usd,
    ROUND(
        revenue_usd * 100.0 /
        NULLIF(SUM(revenue_usd) OVER (), 0),
        2
    ) AS revenue_contribution_percentage
FROM channel_revenue;


-- 6.3 Channel-wise Average Order Value

SELECT
    CASE
        WHEN s.store_key = 0 THEN 'Online'
        ELSE 'Offline'
    END AS sales_channel,
    COUNT(DISTINCT s.order_number) AS total_orders,
    ROUND(
        SUM(s.quantity * p.unit_price_usd) /
        NULLIF(COUNT(DISTINCT s.order_number), 0),
        2
    ) AS average_order_value_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY sales_channel;


-- 6.4 Channel-wise Gross Profit Margin

SELECT
    CASE
        WHEN s.store_key = 0 THEN 'Online'
        ELSE 'Offline'
    END AS sales_channel,
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd))
        * 100.0 /
        NULLIF(SUM(s.quantity * p.unit_price_usd), 0),
        2
    ) AS profit_margin_percentage
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY sales_channel;


-- 6.5 Year-wise Channel Performance

SELECT
    YEAR(s.order_date) AS sales_year,
    CASE
        WHEN s.store_key = 0 THEN 'Online'
        ELSE 'Offline'
    END AS sales_channel,
    COUNT(DISTINCT s.order_number) AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY sales_year, sales_channel
ORDER BY sales_year, sales_channel;


-- 6.6 Category-wise Channel Performance

SELECT
    p.category,
    CASE
        WHEN s.store_key = 0 THEN 'Online'
        ELSE 'Offline'
    END AS sales_channel,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.category, sales_channel
ORDER BY p.category, revenue_usd DESC;


-- 6.7 Country-wise Online Sales Performance

SELECT
    c.country,
    COUNT(DISTINCT s.customer_key)
        AS purchasing_customers,
    COUNT(DISTINCT s.order_number)
        AS total_orders,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd
FROM clean_sales AS s
JOIN clean_customers AS c
    ON s.customer_key = c.customer_key
JOIN clean_products AS p
    ON s.product_key = p.product_key
WHERE s.store_key = 0
GROUP BY c.country
ORDER BY revenue_usd DESC;

-- ============================================
-- SECTION 7: PROFITABILITY AND DELIVERY ANALYSIS
-- ============================================

-- 7.1 Year-wise Profitability Analysis

SELECT
    YEAR(s.order_date) AS sales_year,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity * p.unit_cost_usd), 2)
        AS cost_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd,
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd))
        * 100.0 /
        NULLIF(SUM(s.quantity * p.unit_price_usd), 0),
        2
    ) AS profit_margin_percentage
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY sales_year
ORDER BY sales_year;


-- 7.2 Top 10 Products by Gross Profit

SELECT
    p.product_key,
    p.product_name,
    p.category,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category
ORDER BY gross_profit_usd DESC
LIMIT 10;


-- 7.3 Bottom 10 Products by Gross Profit

SELECT
    p.product_key,
    p.product_name,
    p.category,
    SUM(s.quantity) AS units_sold,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category
ORDER BY gross_profit_usd ASC
LIMIT 10;


-- 7.4 Brand-wise Profit Margin

SELECT
    p.brand,
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS revenue_usd,
    ROUND(SUM(s.quantity *
        (p.unit_price_usd - p.unit_cost_usd)), 2)
        AS gross_profit_usd,
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd))
        * 100.0 /
        NULLIF(SUM(s.quantity * p.unit_price_usd), 0),
        2
    ) AS profit_margin_percentage
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key
GROUP BY p.brand
ORDER BY profit_margin_percentage DESC;


-- 7.5 Online Delivery Time Summary

WITH online_orders AS (
    SELECT
        order_number,
        MIN(order_date) AS order_date,
        MAX(delivery_date) AS delivery_date
    FROM clean_sales
    WHERE store_key = 0
    GROUP BY order_number
    HAVING COUNT(delivery_date) = COUNT(*)
        AND MAX(delivery_date) >= MIN(order_date)
)
SELECT
    COUNT(*) AS delivered_orders,
    MIN(DATEDIFF(delivery_date, order_date))
        AS minimum_delivery_days,
    MAX(DATEDIFF(delivery_date, order_date))
        AS maximum_delivery_days,
    ROUND(
        AVG(DATEDIFF(delivery_date, order_date)), 2
    ) AS average_delivery_days
FROM online_orders;


-- 7.6 Country-wise Average Delivery Time

WITH online_orders AS (
    SELECT
        s.order_number,
        c.country,
        MIN(s.order_date) AS order_date,
        MAX(s.delivery_date) AS delivery_date
    FROM clean_sales AS s
    JOIN clean_customers AS c
        ON s.customer_key = c.customer_key
    WHERE s.store_key = 0
    GROUP BY s.order_number, c.country
    HAVING COUNT(s.delivery_date) = COUNT(*)
        AND MAX(s.delivery_date) >= MIN(s.order_date)
)
SELECT
    country,
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(DATEDIFF(delivery_date, order_date)), 2
    ) AS average_delivery_days
FROM online_orders
GROUP BY country
ORDER BY average_delivery_days;


-- 7.7 Year-wise Average Delivery Time

WITH online_orders AS (
    SELECT
        order_number,
        MIN(order_date) AS order_date,
        MAX(delivery_date) AS delivery_date
    FROM clean_sales
    WHERE store_key = 0
    GROUP BY order_number
    HAVING COUNT(delivery_date) = COUNT(*)
        AND MAX(delivery_date) >= MIN(order_date)
)
SELECT
    YEAR(order_date) AS sales_year,
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(DATEDIFF(delivery_date, order_date)), 2
    ) AS average_delivery_days
FROM online_orders
GROUP BY sales_year
ORDER BY sales_year;


-- 7.8 Delivery Time Distribution

WITH online_orders AS (
    SELECT
        order_number,
        DATEDIFF(
            MAX(delivery_date),
            MIN(order_date)
        ) AS delivery_days
    FROM clean_sales
    WHERE store_key = 0
    GROUP BY order_number
    HAVING COUNT(delivery_date) = COUNT(*)
        AND MAX(delivery_date) >= MIN(order_date)
),
delivery_groups AS (
    SELECT
        order_number,
        CASE
            WHEN delivery_days <= 3 THEN '0-3 Days'
            WHEN delivery_days <= 5 THEN '4-5 Days'
            WHEN delivery_days <= 7 THEN '6-7 Days'
            ELSE 'More than 7 Days'
        END AS delivery_category
    FROM online_orders
)
SELECT
    delivery_category,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        NULLIF(SUM(COUNT(*)) OVER (), 0),
        2
    ) AS order_percentage
FROM delivery_groups
GROUP BY delivery_category
ORDER BY FIELD(
    delivery_category,
    '0-3 Days',
    '4-5 Days',
    '6-7 Days',
    'More than 7 Days'
);