
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- STAGE 07: Advanced SQL and Customer Intelligence

USE retailintel_sql;

-- 1. CUSTOMER SEGMENTATION

WITH customer_summary AS (
    SELECT
        c.customer_id,
        COUNT(DISTINCT s.order_id) AS completed_orders,
        COALESCE(SUM(s.revenue), 0) AS total_spending
    FROM customers c
    LEFT JOIN v_completed_sales s
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id
),
customer_segments AS (
    SELECT *,
        CASE
            WHEN completed_orders = 0 THEN 'No Completed Orders'
            WHEN completed_orders = 1 THEN 'One-Time Customer'
            WHEN completed_orders BETWEEN 2 AND 4
                THEN 'Repeat Customer'
            ELSE 'Loyal Customer'
        END AS customer_segment
    FROM customer_summary
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    SUM(completed_orders) AS completed_orders,
    ROUND(SUM(total_spending), 2) AS total_revenue
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_revenue DESC;


-- 2. REPEAT-PURCHASE ANALYSIS

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS completed_orders
    FROM v_completed_sales
    GROUP BY customer_id
)

SELECT
    COUNT(*) AS purchasing_customers,
    SUM(CASE
        WHEN completed_orders = 1 THEN 1 ELSE 0
    END) AS one_time_customers,

    SUM(CASE
        WHEN completed_orders >= 2 THEN 1 ELSE 0
    END) AS repeat_customers,

    ROUND(
        SUM(CASE
            WHEN completed_orders >= 2 THEN 1 ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS repeat_purchase_rate

FROM customer_orders;


-- 3. TOP 10 CUSTOMERS BY REVENUE

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,
        COUNT(DISTINCT s.order_id) AS completed_orders,
        ROUND(SUM(s.revenue), 2) AS total_revenue
    FROM customers c
    INNER JOIN v_completed_sales s
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.customer_name, c.city
),
ranked_customers AS (
    SELECT *,
        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS customer_rank
    FROM customer_revenue
)

SELECT *
FROM ranked_customers
ORDER BY customer_rank, customer_id
LIMIT 10;


-- 4. MONTH-ON-MONTH REVENUE GROWTH

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
        SUM(revenue) AS current_revenue
    FROM v_completed_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),
revenue_comparison AS (
    SELECT
        sales_month,
        current_revenue,
        LAG(current_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    sales_month,
    ROUND(current_revenue, 2) AS current_revenue,
    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,
    ROUND(
        (current_revenue - previous_month_revenue) * 100
        / NULLIF(previous_month_revenue, 0), 2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY sales_month;
