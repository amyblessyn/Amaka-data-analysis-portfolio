
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- STAGE 04: Data Quality and Integrity Validation

USE retailintel_sql;

-- 1. VERIFY RECORD COUNTS

SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'Branches', COUNT(*) FROM branches

UNION ALL

SELECT 'Products', COUNT(*) FROM products

UNION ALL

SELECT 'Orders', COUNT(*) FROM orders

UNION ALL

SELECT 'Order Items', COUNT(*) FROM order_items;


-- 2. DATA QUALITY CHECKS

SELECT 'Missing customer information' AS validation_check,
       COUNT(*) AS issue_count
FROM customers
WHERE customer_name IS NULL
   OR age IS NULL
   OR gender IS NULL
   OR city IS NULL
   OR registration_date IS NULL

UNION ALL

SELECT 'Invalid product prices', COUNT(*)
FROM products
WHERE unit_cost < 0 OR unit_price <= 0

UNION ALL

SELECT 'Invalid order quantity', COUNT(*)
FROM order_items
WHERE quantity <= 0

UNION ALL

SELECT 'Invalid discount rate', COUNT(*)
FROM order_items
WHERE discount_rate < 0 OR discount_rate > 1

UNION ALL

SELECT 'Orders without customers', COUNT(*)
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL

UNION ALL

SELECT 'Orders without branches', COUNT(*)
FROM orders o
LEFT JOIN branches b
ON o.branch_id = b.branch_id
WHERE b.branch_id IS NULL

UNION ALL

SELECT 'Order items without products', COUNT(*)
FROM order_items oi
LEFT JOIN products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL

UNION ALL

SELECT 'Orders without items', COUNT(*)
FROM orders o
LEFT JOIN order_items oi
ON o.order_id = oi.order_id
WHERE oi.item_id IS NULL

UNION ALL

SELECT 'Order items without orders', COUNT(*)
FROM order_items oi
LEFT JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT 'Orders before customer registration', COUNT(*)
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.order_date < c.registration_date;


-- 3. DUPLICATE ORDER PRODUCT CHECK

SELECT order_id, product_id, COUNT(*) AS occurrences
FROM order_items
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;


-- 4. ORDER STATUS VALIDATION

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders), 2) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
