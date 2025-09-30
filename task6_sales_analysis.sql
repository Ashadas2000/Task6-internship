-- Task 6: Sales Trend Analysis Using Aggregations

-- 1️⃣ Monthly Revenue and Order Volume
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS monthly_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

-- 2️⃣ Difference between COUNT(*) and COUNT(DISTINCT product_id)
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS unique_products
FROM online_sales;

-- 3️⃣ Monthly Revenue Only
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS monthly_revenue
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

-- 4️⃣ Aggregate Functions Example
SELECT
    SUM(amount) AS total_revenue,
    AVG(amount) AS avg_order_value,
    MAX(amount) AS highest_order,
    MIN(amount) AS lowest_order
FROM online_sales;

-- 5️⃣ Handling NULLs in Aggregates
SELECT
    SUM(COALESCE(amount, 0)) AS total_revenue
FROM online_sales;

-- 6️⃣ ORDER BY vs GROUP BY Example
SELECT
    product_id,
    SUM(amount) AS revenue
FROM online_sales
GROUP BY product_id
ORDER BY revenue DESC;

-- 7️⃣ Top 3 Months by Sales
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS monthly_revenue
FROM online_sales
GROUP BY year, month
ORDER BY monthly_revenue DESC
LIMIT 3;
