
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- STAGE 08: Operational Performance Analysis

USE retailintel_sql;

-- 1. SALES CHANNEL PERFORMANCE

SELECT
    sales_channel,
    COUNT(DISTINCT order_id) AS completed_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue - total_cost), 2) AS gross_profit,
    ROUND(
        SUM(revenue) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value
FROM v_completed_sales
GROUP BY sales_channel
ORDER BY total_revenue DESC;


-- 2. DISCOUNT AND PROFITABILITY ANALYSIS

SELECT
    CONCAT(FORMAT(discount_rate * 100, 0), '%')
        AS discount_percentage,
    COUNT(*) AS order_item_count,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue - total_cost), 2) AS gross_profit,
    ROUND(
        SUM(revenue - total_cost) * 100
        / NULLIF(SUM(revenue), 0), 2
    ) AS profit_margin
FROM v_completed_sales
GROUP BY discount_rate
ORDER BY discount_rate;


-- 3. CANCELLATION AND RETURN RATES BY BRANCH

SELECT
    b.branch_name,
    COUNT(o.order_id) AS total_orders,

    SUM(CASE
        WHEN o.order_status = 'Completed' THEN 1 ELSE 0
    END) AS completed_orders,

    SUM(CASE
        WHEN o.order_status = 'Cancelled' THEN 1 ELSE 0
    END) AS cancelled_orders,

    SUM(CASE
        WHEN o.order_status = 'Returned' THEN 1 ELSE 0
    END) AS returned_orders,

    ROUND(
        SUM(CASE
            WHEN o.order_status = 'Cancelled' THEN 1 ELSE 0
        END) * 100.0 / NULLIF(COUNT(o.order_id), 0), 2
    ) AS cancellation_rate,

    ROUND(
        SUM(CASE
            WHEN o.order_status = 'Returned' THEN 1 ELSE 0
        END) * 100.0 / NULLIF(COUNT(o.order_id), 0), 2
    ) AS return_rate

FROM branches b
LEFT JOIN orders o
    ON b.branch_id = o.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY cancellation_rate DESC;


-- 4. PAYMENT METHOD ANALYSIS

SELECT
    payment_method,
    COUNT(DISTINCT order_id) AS completed_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
        SUM(revenue) * 100 /
        NULLIF(
            (SELECT SUM(revenue) FROM v_completed_sales),
            0
        ), 2
    ) AS revenue_share
FROM v_completed_sales
GROUP BY payment_method
ORDER BY total_revenue DESC;
