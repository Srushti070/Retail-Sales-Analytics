USE retail_analytics;

-- ============================================
-- RETAIL SALES ANALYTICS
-- Business KPI Calculations
-- ============================================


-- 1. Total Revenue (USD)

SELECT
    ROUND(SUM(s.quantity * p.unit_price_usd), 2)
        AS total_revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key;


-- 2. Total Cost (USD)

SELECT
    ROUND(SUM(s.quantity * p.unit_cost_usd), 2)
        AS total_cost_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key;


-- 3. Gross Profit (USD)

SELECT
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd)),
        2
    ) AS gross_profit_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key;


-- 4. Gross Profit Margin (%)

SELECT
    ROUND(
        SUM(s.quantity *
            (p.unit_price_usd - p.unit_cost_usd))
        / NULLIF(SUM(s.quantity * p.unit_price_usd), 0)
        * 100,
        2
    ) AS gross_profit_margin_percentage
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key;


-- 5. Total Orders

SELECT
    COUNT(DISTINCT order_number) AS total_orders
FROM clean_sales;


-- 6. Total Units Sold

SELECT
    SUM(quantity) AS total_units_sold
FROM clean_sales;


-- 7. Total Purchasing Customers

SELECT
    COUNT(DISTINCT customer_key)
        AS total_purchasing_customers
FROM clean_sales;


-- 8. Average Order Value (USD)

SELECT
    ROUND(
        SUM(s.quantity * p.unit_price_usd)
        / NULLIF(COUNT(DISTINCT s.order_number), 0),
        2
    ) AS average_order_value_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key;


-- 9. Average Online Delivery Time (Days)

SELECT
    ROUND(
        AVG(DATEDIFF(delivery_date, order_date)),
        2
    ) AS average_delivery_days
FROM (
    SELECT
        order_number,
        MIN(order_date) AS order_date,
        MAX(delivery_date) AS delivery_date
    FROM clean_sales
    WHERE store_key = 0
        AND delivery_date IS NOT NULL
    GROUP BY order_number
) AS online_orders;