-- =============================================================
-- FMCG Sales Analytics — Core KPI Queries
-- File: sql/02_kpi_queries.sql
-- Author: Suhani Bisht
-- =============================================================


-- =============================================================
-- SECTION 1: OVERALL BUSINESS KPIs
-- =============================================================

-- 1.1 Total Revenue, Units Sold, Number of Orders
SELECT
    COUNT(DISTINCT o.order_id)                          AS total_orders,
    SUM(oi.quantity)                                    AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2)
                                                        AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100))
          / COUNT(DISTINCT o.order_id), 2)              AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed';


-- 1.2 Monthly Revenue Trend
SELECT
    strftime('%Y-%m', o.order_date)                    AS month,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2) AS monthly_revenue,
    COUNT(DISTINCT o.order_id)                         AS order_count
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY 1
ORDER BY 1;


-- 1.3 Month-over-Month Revenue Growth (%)
WITH monthly AS (
    SELECT
        strftime('%Y-%m', o.order_date) AS month,
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY 1
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100, 2
    ) AS mom_growth_pct
FROM monthly;


-- =============================================================
-- SECTION 2: CATEGORY PERFORMANCE
-- =============================================================

-- 2.1 Revenue and Units by Category
SELECT
    p.category,
    COUNT(DISTINCT oi.order_id)                                           AS orders,
    SUM(oi.quantity)                                                      AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2) AS revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)) * 100.0
        / SUM(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)))
            OVER (), 2
    )                                                                     AS revenue_share_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY revenue DESC;


-- 2.2 Sub-Category Drill-down
SELECT
    p.category,
    p.sub_category,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2) AS revenue,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY 1, 2
ORDER BY 1, revenue DESC;


-- =============================================================
-- SECTION 3: TOP SKUS & BRANDS
-- =============================================================

-- 3.1 Top 10 Revenue-Generating SKUs
SELECT
    p.sku_code,
    p.product_name,
    p.brand,
    p.category,
    SUM(oi.quantity)                                                           AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2)  AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY 1, 2, 3, 4
ORDER BY revenue DESC
LIMIT 10;


-- 3.2 Brand Performance
SELECT
    p.brand,
    COUNT(DISTINCT p.product_id)                                               AS sku_count,
    SUM(oi.quantity)                                                           AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2)  AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.brand
ORDER BY revenue DESC;


-- =============================================================
-- SECTION 4: REGIONAL & CUSTOMER ANALYSIS
-- =============================================================

-- 4.1 Revenue by Region
SELECT
    r.region_name,
    r.zone,
    COUNT(DISTINCT o.order_id)                                                 AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2)  AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
WHERE o.status = 'Completed'
GROUP BY 1, 2
ORDER BY revenue DESC;


-- 4.2 Revenue by Customer Segment
SELECT
    c.segment,
    COUNT(DISTINCT o.order_id)                                                 AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2)  AS revenue,
    ROUND(AVG(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2)  AS avg_item_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.status = 'Completed'
GROUP BY c.segment
ORDER BY revenue DESC;


-- =============================================================
-- SECTION 5: REVIEW PERFORMANCE
-- =============================================================

-- 5.1 Average Rating by Product (Top 20)
SELECT
    p.product_name,
    p.category,
    COUNT(rv.review_id)        AS review_count,
    ROUND(AVG(rv.rating), 2)   AS avg_rating
FROM reviews rv
JOIN products p ON rv.product_id = p.product_id
GROUP BY 1, 2
HAVING review_count >= 5
ORDER BY avg_rating DESC
LIMIT 20;


-- 5.2 Average Rating by Category
SELECT
    p.category,
    COUNT(rv.review_id)      AS review_count,
    ROUND(AVG(rv.rating), 2) AS avg_rating,
    SUM(CASE WHEN rv.rating >= 4 THEN 1 ELSE 0 END) AS positive_reviews,
    SUM(CASE WHEN rv.rating <= 2 THEN 1 ELSE 0 END) AS negative_reviews
FROM reviews rv
JOIN products p ON rv.product_id = p.product_id
GROUP BY p.category
ORDER BY avg_rating DESC;


-- 5.3 Rating vs Revenue Correlation (Product Level)
SELECT
    p.product_name,
    ROUND(AVG(rv.rating), 2)                                                  AS avg_rating,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
LEFT JOIN reviews rv ON p.product_id = rv.product_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.product_name
HAVING COUNT(rv.review_id) >= 3
ORDER BY avg_rating DESC;


-- =============================================================
-- SECTION 6: DELIVERY ANALYSIS
-- =============================================================

-- 6.1 Overall Delivery Performance
SELECT
    COUNT(*)                                                           AS total_deliveries,
    SUM(CASE WHEN d.status = 'On-Time' THEN 1 ELSE 0 END)            AS on_time,
    SUM(CASE WHEN d.status = 'Delayed' THEN 1 ELSE 0 END)            AS delayed,
    SUM(CASE WHEN d.status = 'Returned' THEN 1 ELSE 0 END)           AS returned,
    ROUND(
        SUM(CASE WHEN d.status = 'On-Time' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    )                                                                  AS on_time_rate_pct,
    ROUND(AVG(d.delivery_days), 2)                                    AS avg_delivery_days
FROM deliveries d;


-- 6.2 Delivery Performance by Logistics Partner
SELECT
    d.logistics_partner,
    COUNT(*)                                                           AS deliveries,
    ROUND(
        SUM(CASE WHEN d.status = 'On-Time' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    )                                                                  AS on_time_pct,
    ROUND(AVG(d.delivery_days), 2)                                    AS avg_days
FROM deliveries d
GROUP BY d.logistics_partner
ORDER BY on_time_pct DESC;


-- 6.3 Delayed Orders Detail (for investigation)
SELECT
    o.order_id,
    o.order_date,
    d.expected_date,
    d.actual_date,
    d.delivery_days,
    d.logistics_partner,
    c.segment,
    r.region_name
FROM deliveries d
JOIN orders o ON d.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
WHERE d.status = 'Delayed'
ORDER BY d.delivery_days DESC
LIMIT 50;


-- =============================================================
-- SECTION 7: RETURNS & CANCELLATIONS
-- =============================================================

-- 7.1 Return Rate by Category
SELECT
    p.category,
    COUNT(DISTINCT o.order_id)                                         AS total_orders,
    SUM(CASE WHEN o.status = 'Returned' THEN 1 ELSE 0 END)            AS returns,
    ROUND(
        SUM(CASE WHEN o.status = 'Returned' THEN 1 ELSE 0 END) * 100.0
        / COUNT(DISTINCT o.order_id), 2
    )                                                                  AS return_rate_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY return_rate_pct DESC;
