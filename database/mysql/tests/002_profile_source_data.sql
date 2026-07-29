USE ecommerce;

-- =========================================================
-- 1. Row counts
-- =========================================================

SELECT 'customers' AS table_name, COUNT(*) AS row_count
FROM customers

UNION ALL

SELECT 'addresses', COUNT(*)
FROM addresses

UNION ALL

SELECT 'categories', COUNT(*)
FROM categories

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'inventory', COUNT(*)
FROM inventory

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items

UNION ALL

SELECT 'payments', COUNT(*)
FROM payments

UNION ALL

SELECT 'shipments', COUNT(*)
FROM shipments;


-- =========================================================
-- 2. Data-quality checks
--
-- issue_count = 0 means PASSED
-- issue_count > 0 means FAILED
-- =========================================================

SELECT
    'null_customer_updated_at' AS check_name,
    COUNT(*) AS issue_count,
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END AS check_status
FROM customers
WHERE updated_at IS NULL

UNION ALL

SELECT
    'null_order_updated_at',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM orders
WHERE updated_at IS NULL

UNION ALL

SELECT
    'duplicate_customer_emails',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM (
    SELECT email
    FROM customers
    GROUP BY email
    HAVING COUNT(*) > 1
) AS duplicate_emails

UNION ALL

SELECT
    'duplicate_product_skus',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM (
    SELECT sku
    FROM products
    GROUP BY sku
    HAVING COUNT(*) > 1
) AS duplicate_skus

UNION ALL

SELECT
    'duplicate_order_numbers',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM (
    SELECT order_number
    FROM orders
    GROUP BY order_number
    HAVING COUNT(*) > 1
) AS duplicate_orders

UNION ALL

SELECT
    'orphan_orders_without_customer',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL

UNION ALL

SELECT
    'orphan_order_items_without_order',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT
    'orphan_order_items_without_product',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL

UNION ALL

SELECT
    'invalid_order_totals',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM orders
WHERE ABS(
    total_amount
    - (
        subtotal_amount
        - discount_amount
        + tax_amount
        + shipping_amount
      )
) > 0.01

UNION ALL

SELECT
    'invalid_order_items',
    COUNT(*),
    CASE
        WHEN COUNT(*) = 0 THEN 'PASSED'
        ELSE 'FAILED'
    END
FROM order_items
WHERE quantity <= 0
   OR unit_price < 0
   OR discount_amount < 0
   OR line_amount < 0;