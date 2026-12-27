
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- STAGE 06: Sales Trends and Performance Analysis

USE retailintel_sql;

-- 1. MONTHLY SALES PERFORMANCE

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(total_cost), 2) AS total_cost,
    ROUND(SUM(revenue - total_cost), 2) AS gross_profit
FROM v_completed_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;


-- 2. BRANCH PERFORMANCE ANALYSIS

SELECT
    branch_name,
    branch_city,
    COUNT(DISTINCT order_id) AS completed_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue - total_cost), 2) AS gross_profit,
    ROUND(
        SUM(revenue - total_cost) * 100
        / NULLIF(SUM(revenue), 0), 2
    ) AS profit_margin
FROM v_completed_sales
GROUP BY branch_name, branch_city
ORDER BY gross_profit DESC;


-- 3. PRODUCT CATEGORY PERFORMANCE

SELECT
    category,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(total_cost), 2) AS total_cost,
    ROUND(SUM(revenue - total_cost), 2) AS gross_profit,
    ROUND(
        SUM(revenue - total_cost) * 100
        / NULLIF(SUM(revenue), 0), 2
    ) AS profit_margin
FROM v_completed_sales
GROUP BY category
ORDER BY gross_profit DESC;


-- 4. TOP 10 MOST PROFITABLE PRODUCTS

SELECT
    product_name,
    category,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue - total_cost), 2) AS gross_profit
FROM v_completed_sales
GROUP BY product_id, product_name, category
ORDER BY gross_profit DESC, product_id
LIMIT 10;
