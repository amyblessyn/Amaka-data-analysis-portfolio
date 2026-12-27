
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- STAGE 05: Retail Sales and Profitability Analysis

USE retailintel_sql;

-- 1. CREATE COMPLETED SALES ANALYTICAL VIEW

CREATE OR REPLACE VIEW v_completed_sales AS
SELECT
    o.order_id,
    o.order_date,
    o.customer_id,
    o.sales_channel,
    o.payment_method,
    b.branch_name,
    b.city AS branch_city,
    p.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_cost,
    oi.unit_price,
    oi.discount_rate,

    ROUND(
        oi.quantity * oi.unit_price *
        (1 - oi.discount_rate), 2
    ) AS revenue,

    ROUND(
        oi.quantity * oi.unit_cost, 2
    ) AS total_cost

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

INNER JOIN products p
    ON oi.product_id = p.product_id

INNER JOIN branches b
    ON o.branch_id = b.branch_id

WHERE o.order_status = 'Completed';


-- 2. BUSINESS PERFORMANCE KPI ANALYSIS

SELECT
    COUNT(DISTINCT order_id) AS completed_orders,
    COUNT(DISTINCT customer_id) AS active_customers,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(total_cost), 2) AS total_cost,

    ROUND(
        SUM(revenue) - SUM(total_cost), 2
    ) AS gross_profit,

    ROUND(
        (SUM(revenue) - SUM(total_cost)) * 100
        / NULLIF(SUM(revenue), 0), 2
    ) AS gross_profit_margin,

    ROUND(
        SUM(revenue) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value

FROM v_completed_sales;
