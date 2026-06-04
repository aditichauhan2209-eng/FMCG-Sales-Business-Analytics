-- =============================================================
-- FMCG Sales Analytics — Schema & Import Notes
-- File: sql/01_schema.sql
-- Compatible: SQLite | MySQL | PostgreSQL
-- Author: Suhani Bisht
-- =============================================================

-- -------------------------------------------------------------
-- DROP TABLES (clean re-run)
-- -------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS regions;

-- -------------------------------------------------------------
-- TABLE: regions
-- -------------------------------------------------------------
CREATE TABLE regions (
    region_id     INTEGER PRIMARY KEY,
    region_name   VARCHAR(100) NOT NULL,
    zone          VARCHAR(50),           -- North / South / East / West
    state         VARCHAR(100)
);

-- -------------------------------------------------------------
-- TABLE: customers
-- -------------------------------------------------------------
CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name VARCHAR(200),
    segment       VARCHAR(50),           -- Retail / Wholesale / HoReCa
    region_id     INTEGER REFERENCES regions(region_id),
    created_date  DATE
);

-- -------------------------------------------------------------
-- TABLE: products
-- -------------------------------------------------------------
CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    sku_code      VARCHAR(50) NOT NULL UNIQUE,
    product_name  VARCHAR(300) NOT NULL,
    brand         VARCHAR(100),
    category      VARCHAR(100),          -- e.g. Beverages, Snacks, Dairy
    sub_category  VARCHAR(100),
    unit_of_measure VARCHAR(20),         -- KG / Litre / Pack / Unit
    mrp           DECIMAL(10,2),         -- Maximum Retail Price
    cost_price    DECIMAL(10,2)
);

-- -------------------------------------------------------------
-- TABLE: orders
-- -------------------------------------------------------------
CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER REFERENCES customers(customer_id),
    order_date    DATE NOT NULL,
    channel       VARCHAR(50),           -- Online / Offline / Modern Trade
    payment_mode  VARCHAR(50),           -- Cash / Card / UPI / Credit
    status        VARCHAR(30)            -- Completed / Returned / Cancelled
);

-- -------------------------------------------------------------
-- TABLE: order_items
-- -------------------------------------------------------------
CREATE TABLE order_items (
    item_id       INTEGER PRIMARY KEY,
    order_id      INTEGER REFERENCES orders(order_id),
    product_id    INTEGER REFERENCES products(product_id),
    quantity      INTEGER NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    discount_pct  DECIMAL(5,2) DEFAULT 0,
    line_revenue  DECIMAL(12,2) GENERATED ALWAYS AS
                  (quantity * unit_price * (1 - discount_pct / 100)) VIRTUAL
    -- NOTE: Remove GENERATED column for SQLite < 3.31 or MySQL < 5.7.6;
    --       compute in queries instead: quantity * unit_price * (1 - discount_pct/100)
);

-- -------------------------------------------------------------
-- TABLE: deliveries
-- -------------------------------------------------------------
CREATE TABLE deliveries (
    delivery_id       INTEGER PRIMARY KEY,
    order_id          INTEGER REFERENCES orders(order_id),
    expected_date     DATE,
    actual_date       DATE,
    delivery_days     INTEGER,           -- actual_date - order_date
    status            VARCHAR(30),       -- On-Time / Delayed / Returned
    logistics_partner VARCHAR(100)
);

-- -------------------------------------------------------------
-- TABLE: reviews
-- -------------------------------------------------------------
CREATE TABLE reviews (
    review_id     INTEGER PRIMARY KEY,
    product_id    INTEGER REFERENCES products(product_id),
    order_id      INTEGER REFERENCES orders(order_id),
    rating        DECIMAL(2,1),          -- 1.0 to 5.0
    review_text   TEXT,
    review_date   DATE
);

-- =============================================================
-- CSV IMPORT NOTES
-- =============================================================

-- SQLITE (run from project root):
-- .mode csv
-- .import data/raw/products.csv products
-- .import data/raw/customers.csv customers
-- .import data/raw/regions.csv regions
-- .import data/raw/orders.csv orders
-- .import data/raw/order_items.csv order_items
-- .import data/raw/deliveries.csv deliveries
-- .import data/raw/reviews.csv reviews

-- MYSQL:
-- LOAD DATA INFILE '/path/to/data/raw/orders.csv'
-- INTO TABLE orders FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n' IGNORE 1 ROWS;

-- POSTGRESQL:
-- COPY orders FROM '/path/to/data/raw/orders.csv' CSV HEADER;
