CREATE TABLE online_retail_data (
    invoice_no VARCHAR(20),
    stock_code VARCHAR(50),
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    unit_price NUMERIC(10,2),
    customer_id NUMERIC,
    country VARCHAR(100),
    is_cancelled BOOLEAN,
    missing_customer_id BOOLEAN,
    line_total NUMERIC(12,2),
    invoice_month VARCHAR(20),
    invoice_date_only DATE
);



SELECT COUNT(*) AS total_rows
FROM online_retail_data;


SELECT *
FROM online_retail_data
LIMIT 5;


-- =========================================
-- QUERY 1: TOTAL RECORDS
-- =========================================

SELECT
    COUNT(*) AS total_rows
FROM online_retail_data;


-- =========================================
-- QUERY 2: TOTAL REVENUE
-- =========================================

SELECT
    ROUND(SUM(line_total), 2) AS total_revenue
FROM online_retail_data;


-- =========================================
-- QUERY 3: TOTAL CUSTOMERS
-- =========================================

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM online_retail_data;


-- =========================================
-- QUERY 4: TOTAL COUNTRIES
-- =========================================

SELECT
    COUNT(DISTINCT country) AS total_countries
FROM online_retail_data;


-- =========================================
-- QUERY 5: REVENUE BY COUNTRY
-- =========================================

SELECT
    country,
    ROUND(SUM(line_total), 2) AS revenue
FROM online_retail_data
GROUP BY country
ORDER BY revenue DESC;


-- =========================================
-- QUERY 6: MONTHLY REVENUE TREND
-- =========================================

SELECT
    invoice_month,
    ROUND(SUM(line_total), 2) AS revenue,
    SUM(quantity) AS quantity_sold,
    COUNT(DISTINCT invoice_no) AS orders
FROM online_retail_data
GROUP BY invoice_month
ORDER BY invoice_month;


-- =========================================
-- QUERY 7: TOP 10 PRODUCTS
-- =========================================

SELECT
    description,
    SUM(quantity) AS units_sold,
    ROUND(SUM(line_total), 2) AS revenue
FROM online_retail_data
GROUP BY description
ORDER BY units_sold DESC
LIMIT 10;


-- =========================================
-- QUERY 8: TOP 10 CUSTOMERS
-- =========================================

SELECT
    customer_id,
    ROUND(SUM(line_total), 2) AS revenue
FROM online_retail_data
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 10;