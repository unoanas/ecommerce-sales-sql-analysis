-- =====================================================================
-- Olist E-Commerce — Schema + Load
-- Run this first. It creates all 9 tables, then loads the CSVs.
--
-- HOW TO LOAD:
--   Option 1 (psql):   run this whole file with:  \i sql/00_schema_and_load.sql
--   Option 2 (DBeaver): run the CREATE TABLE block, then use the
--                       CSV import wizard for each table (right-click table
--                       → Import Data). Easiest if \copy paths give you trouble.
--
-- NOTE: run psql from the PROJECT ROOT so the relative data/ paths resolve.
-- =====================================================================

-- ---------- DROP (safe re-run) ----------
DROP TABLE IF EXISTS order_items, order_payments, order_reviews,
                     orders, products, sellers, customers,
                     geolocation, category_translation CASCADE;

-- ---------- CREATE TABLES ----------

CREATE TABLE customers (
    customer_id              TEXT,
    customer_unique_id       TEXT,
    customer_zip_code_prefix INTEGER,
    customer_city            TEXT,
    customer_state           TEXT
);

CREATE TABLE orders (
    order_id                       TEXT,
    customer_id                    TEXT,
    order_status                   TEXT,
    order_purchase_timestamp       TIMESTAMP,
    order_approved_at              TIMESTAMP,
    order_delivered_carrier_date   TIMESTAMP,
    order_delivered_customer_date  TIMESTAMP,
    order_estimated_delivery_date  TIMESTAMP
);

CREATE TABLE order_items (
    order_id            TEXT,
    order_item_id       INTEGER,
    product_id          TEXT,
    seller_id           TEXT,
    shipping_limit_date TIMESTAMP,
    price               NUMERIC(10,2),
    freight_value       NUMERIC(10,2)
);

CREATE TABLE order_payments (
    order_id             TEXT,
    payment_sequential   INTEGER,
    payment_type         TEXT,
    payment_installments INTEGER,
    payment_value        NUMERIC(10,2)
);

CREATE TABLE order_reviews (
    review_id               TEXT,
    order_id                TEXT,
    review_score            INTEGER,
    review_comment_title    TEXT,
    review_comment_message  TEXT,
    review_creation_date    TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);

-- NOTE: the Olist file misspells two columns as "lenght". Kept as-is
-- so the CSV headers match on import. You can rename after loading.
CREATE TABLE products (
    product_id                 TEXT,
    product_category_name      TEXT,
    product_name_lenght        INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty         INTEGER,
    product_weight_g           INTEGER,
    product_length_cm          INTEGER,
    product_height_cm          INTEGER,
    product_width_cm           INTEGER
);

CREATE TABLE sellers (
    seller_id              TEXT,
    seller_zip_code_prefix INTEGER,
    seller_city            TEXT,
    seller_state           TEXT
);

CREATE TABLE geolocation (
    geolocation_zip_code_prefix INTEGER,
    geolocation_lat             NUMERIC,
    geolocation_lng             NUMERIC,
    geolocation_city            TEXT,
    geolocation_state           TEXT
);

CREATE TABLE category_translation (
    product_category_name         TEXT,
    product_category_name_english TEXT
);

-- ---------- LOAD CSVs (psql \copy — client-side, no server perms needed) ----------
-- If a timestamp column has blanks (e.g. undelivered orders), CSV mode
-- treats empty fields as NULL automatically.

\copy customers            FROM 'data/olist_customers_dataset.csv'            WITH (FORMAT csv, HEADER true);
\copy orders               FROM 'data/olist_orders_dataset.csv'               WITH (FORMAT csv, HEADER true);
\copy order_items          FROM 'data/olist_order_items_dataset.csv'          WITH (FORMAT csv, HEADER true);
\copy order_payments       FROM 'data/olist_order_payments_dataset.csv'       WITH (FORMAT csv, HEADER true);
\copy order_reviews        FROM 'data/olist_order_reviews_dataset.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'LATIN1');
\copy products             FROM 'data/olist_products_dataset.csv'             WITH (FORMAT csv, HEADER true);
\copy sellers              FROM 'data/olist_sellers_dataset.csv'              WITH (FORMAT csv, HEADER true);
\copy geolocation          FROM 'data/olist_geolocation_dataset.csv'          WITH (FORMAT csv, HEADER true);
\copy category_translation FROM 'data/product_category_name_translation.csv'  WITH (FORMAT csv, HEADER true);

-- ---------- INDEXES (speed up the joins you'll write later) ----------
CREATE INDEX idx_orders_customer     ON orders(customer_id);
CREATE INDEX idx_items_order         ON order_items(order_id);
CREATE INDEX idx_items_product       ON order_items(product_id);
CREATE INDEX idx_payments_order      ON order_payments(order_id);
CREATE INDEX idx_reviews_order       ON order_reviews(order_id);

-- ---------- SANITY CHECK ----------
SELECT 'customers' AS tbl, COUNT(*) FROM customers
UNION ALL SELECT 'orders',      COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'reviews',     COUNT(*) FROM order_reviews
UNION ALL SELECT 'products',    COUNT(*) FROM products;
-- Expected ballpark: ~99k customers, ~99k orders, ~112k order_items.
