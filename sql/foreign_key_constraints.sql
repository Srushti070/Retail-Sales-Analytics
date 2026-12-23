USE retail_analytics;
-- Customer relationship

ALTER TABLE clean_sales
ADD CONSTRAINT fk_sales_customer
FOREIGN KEY (customer_key)
REFERENCES clean_customers(customer_key);


-- Product relationship

ALTER TABLE clean_sales
ADD CONSTRAINT fk_sales_product
FOREIGN KEY (product_key)
REFERENCES clean_products(product_key);


-- Store relationship

ALTER TABLE clean_sales
ADD CONSTRAINT fk_sales_store
FOREIGN KEY (store_key)
REFERENCES clean_stores(store_key);
ALTER TABLE clean_sales
MODIFY COLUMN currency_code CHAR(3) NOT NULL;

ALTER TABLE clean_sales
ADD CONSTRAINT fk_sales_exchange_rate
FOREIGN KEY (order_date, currency_code)
REFERENCES clean_exchange_rates(exchange_date, currency);

SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'retail_analytics'
AND TABLE_NAME = 'clean_sales'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY CONSTRAINT_NAME, ORDINAL_POSITION;