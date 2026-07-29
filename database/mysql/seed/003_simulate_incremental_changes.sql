USE ecommerce;

-- =========================================================
-- 1. INSERT: new customer
-- =========================================================

INSERT INTO customers (
    first_name,
    last_name,
    email,
    phone,
    date_of_birth,
    customer_status
)
VALUES (
    'Lena',
    'Fischer',
    'lena.fischer@example.com',
    '+495555555555',
    '1993-08-18',
    'active'
);

SET @new_customer_id = LAST_INSERT_ID();

-- =========================================================
-- 2. INSERT: billing and shipping addresses for new customer
-- =========================================================

INSERT INTO addresses (
    customer_id,
    address_type,
    address_line_1,
    city,
    state_region,
    postal_code,
    country_code,
    is_default
)
VALUES
    (
        @new_customer_id,
        'billing',
        'Lake Street 12',
        'Cologne',
        'North Rhine-Westphalia',
        '50667',
        'DE',
        TRUE
    ),
    (
        @new_customer_id,
        'shipping',
        'Lake Street 12',
        'Cologne',
        'North Rhine-Westphalia',
        '50667',
        'DE',
        TRUE
    );

SET @new_billing_address_id = (
    SELECT MIN(address_id)
    FROM addresses
    WHERE customer_id = @new_customer_id
);

SET @new_shipping_address_id = (
    SELECT MAX(address_id)
    FROM addresses
    WHERE customer_id = @new_customer_id
);

-- =========================================================
-- 3. UPDATE: existing customer
-- This should automatically update updated_at
-- =========================================================

UPDATE customers
SET
    phone = '+491234567890',
    customer_status = 'active'
WHERE customer_id = 1;

-- =========================================================
-- 4. INSERT: new order
-- =========================================================

INSERT INTO orders (
    customer_id,
    billing_address_id,
    shipping_address_id,
    order_number,
    order_status,
    order_date,
    currency_code,
    subtotal_amount,
    discount_amount,
    tax_amount,
    shipping_amount,
    total_amount
)
VALUES (
    @new_customer_id,
    @new_billing_address_id,
    @new_shipping_address_id,
    'ORD-1004',
    'confirmed',
    UTC_TIMESTAMP(6),
    'EUR',
    999.00,
    50.00,
    180.31,
    0.00,
    1129.31
);

SET @new_order_id = LAST_INSERT_ID();

-- =========================================================
-- 5. INSERT: order item
-- =========================================================

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price,
    discount_amount,
    line_amount
)
VALUES (
    @new_order_id,
    3,
    1,
    999.00,
    50.00,
    949.00
);

-- =========================================================
-- 6. INSERT: payment
-- =========================================================

INSERT INTO payments (
    order_id,
    payment_reference,
    payment_method,
    payment_status,
    payment_amount,
    paid_at
)
VALUES (
    @new_order_id,
    'PAY-1004',
    'card',
    'authorized',
    1129.31,
    NULL
);

-- =========================================================
-- 7. INSERT: shipment
-- =========================================================

INSERT INTO shipments (
    order_id,
    tracking_number,
    carrier_name,
    shipment_status,
    shipped_at,
    delivered_at
)
VALUES (
    @new_order_id,
    NULL,
    NULL,
    'pending',
    NULL,
    NULL
);

-- =========================================================
-- 8. UPDATE: existing order status
-- This should automatically update updated_at
-- =========================================================

UPDATE orders
SET order_status = 'delivered'
WHERE order_number = 'ORD-1002';

-- =========================================================
-- 9. SOFT DELETE: existing customer
-- We do not physically delete the row
-- =========================================================

UPDATE customers
SET
    is_deleted = TRUE,
    customer_status = 'inactive'
WHERE customer_id = 4;