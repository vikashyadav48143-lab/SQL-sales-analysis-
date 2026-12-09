-- ============================================================
-- SKILL NEXUS - WEEK 2: SQL FOR DATA ANALYSIS
-- Project: Sales Data Analysis
-- Database: skillnexus_sales
-- Table: sales
--
-- Dataset verification shared by the student:
-- 200 rows | 200 unique order IDs
-- Total revenue: 2,420,107.00
-- Average order value: 12,100.535
-- ============================================================

USE skillnexus_sales;

-- 1. Preview the sales data
SELECT *
FROM sales
LIMIT 10;

-- 2. Count total records
SELECT COUNT(*) AS total_records
FROM sales;

-- 3. Filter sales from the West region
SELECT *
FROM sales
WHERE region = 'West';

-- 4. Display the 10 highest-value orders
SELECT
    order_id,
    customer_name,
    total_price
FROM sales
ORDER BY total_price DESC
LIMIT 10;

-- 5. Calculate category-wise revenue
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 6. Calculate order count and average order value by category
SELECT
    category,
    COUNT(*) AS order_count,
    AVG(total_price) AS average_order_value
FROM sales
GROUP BY category
ORDER BY average_order_value DESC;

-- 7. Calculate overall order count, average order value,
--    and total quantity sold
SELECT
    COUNT(*) AS total_orders,
    AVG(total_price) AS average_order_value,
    SUM(quantity) AS total_quantity_sold
FROM sales;

-- 8. Identify the top 10 customers by total spending
SELECT
    customer_name,
    SUM(total_price) AS total_spend,
    COUNT(*) AS order_count
FROM sales
GROUP BY customer_name
ORDER BY total_spend DESC
LIMIT 10;

-- 9. Find orders whose value is greater than the overall average
SELECT
    order_id,
    customer_name,
    total_price
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
)
ORDER BY total_price DESC;

-- 10. Classify orders using a CASE statement.
--     These are example thresholds for this exercise.
SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 20000 THEN 'High Value'
        WHEN total_price >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_segment
FROM sales
ORDER BY total_price DESC;

-- 11. Join each order to a customer spending summary
SELECT
    s.order_id,
    s.customer_name,
    s.total_price,
    c.customer_total_spend
FROM sales AS s
INNER JOIN (
    SELECT
        customer_name,
        SUM(total_price) AS customer_total_spend
    FROM sales
    GROUP BY customer_name
) AS c
    ON s.customer_name = c.customer_name
ORDER BY
    c.customer_total_spend DESC,
    s.order_id;

-- 12. Calculate revenue and order count by region
SELECT
    region,
    SUM(total_price) AS total_revenue,
    COUNT(*) AS order_count
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- 13. Final dataset verification
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids,
    SUM(total_price) AS total_revenue,
    AVG(total_price) AS average_order_value
FROM sales;

-- End of Week 2 SQL assignment
