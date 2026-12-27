
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- FINAL STAGE: Business Results Reconciliation

USE retailintel_sql;

SELECT
    'Completed Orders' AS validation_check,
    COUNT(DISTINCT order_id) AS actual_value,
    850 AS expected_value,
    IF(COUNT(DISTINCT order_id) = 850, 'PASS', 'FAIL')
        AS test_result
FROM v_completed_sales

UNION ALL

SELECT 'Active Customers',
    COUNT(DISTINCT customer_id), 194,
    IF(COUNT(DISTINCT customer_id) = 194, 'PASS', 'FAIL')
FROM v_completed_sales

UNION ALL

SELECT 'Units Sold',
    SUM(quantity), 2679,
    IF(SUM(quantity) = 2679, 'PASS', 'FAIL')
FROM v_completed_sales

UNION ALL

SELECT 'Total Revenue',
    SUM(revenue), 22542760,
    IF(SUM(revenue) = 22542760, 'PASS', 'FAIL')
FROM v_completed_sales

UNION ALL

SELECT 'Total Cost',
    SUM(total_cost), 14373250,
    IF(SUM(total_cost) = 14373250, 'PASS', 'FAIL')
FROM v_completed_sales

UNION ALL

SELECT 'Gross Profit',
    SUM(revenue - total_cost), 8169510,
    IF(SUM(revenue - total_cost) = 8169510, 'PASS', 'FAIL')
FROM v_completed_sales;
