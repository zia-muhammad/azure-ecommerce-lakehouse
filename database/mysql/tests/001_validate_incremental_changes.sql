USE ecommerce;

-- New customer
SELECT
    customer_id,
    first_name,
    last_name,
    email,
    customer_status,
    is_deleted,
    created_at,
    updated_at
FROM customers
WHERE email = 'lena.fischer@example.com';

-- Updated customer
SELECT
    customer_id,
    phone,
    updated_at
FROM customers
WHERE customer_id = 1;

-- Soft-deleted customer
SELECT
    customer_id,
    first_name,
    last_name,
    customer_status,
    is_deleted,
    updated_at
FROM customers
WHERE customer_id = 4;

-- New order
SELECT
    order_id,
    order_number,
    order_status,
    total_amount,
    created_at,
    updated_at
FROM orders
WHERE order_number = 'ORD-1004';

-- Updated order
SELECT
    order_id,
    order_number,
    order_status,
    updated_at
FROM orders
WHERE order_number = 'ORD-1002';

-- Current row counts
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'addresses', COUNT(*) FROM addresses
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'shipments', COUNT(*) FROM shipments;