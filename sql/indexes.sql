CREATE INDEX IF NOT EXISTS idx_order_date
ON sales_data(order_date);

CREATE INDEX IF NOT EXISTS idx_customer
ON sales_data(customer_id);

CREATE INDEX IF NOT EXISTS idx_product
ON sales_data(product_id);

CREATE INDEX IF NOT EXISTS idx_category
ON sales_data(category);

CREATE INDEX IF NOT EXISTS idx_region
ON sales_data(region);
