USE ecommerce;

INSERT INTO customers (
    first_name,
    last_name,
    email,
    phone,
    date_of_birth,
    customer_status
)
VALUES
    ('Zia', 'Muhammad', 'zia@example.com', '+491111111111', '1992-05-10', 'active'),
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', '+492222222222', '1988-03-15', 'active'),
    ('Omar', 'Khan', 'omar.khan@example.com', '+493333333333', '1990-09-22', 'active'),
    ('Sara', 'Ali', 'sara.ali@example.com', '+494444444444', '1995-12-01', 'active');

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
    (1, 'billing', 'Example Street 1', 'Berlin', 'Berlin', '10115', 'DE', TRUE),
    (1, 'shipping', 'Example Street 1', 'Berlin', 'Berlin', '10115', 'DE', TRUE),
    (2, 'billing', 'Market Street 20', 'Munich', 'Bavaria', '80331', 'DE', TRUE),
    (2, 'shipping', 'Market Street 20', 'Munich', 'Bavaria', '80331', 'DE', TRUE),
    (3, 'billing', 'River Road 5', 'Hamburg', 'Hamburg', '20095', 'DE', TRUE),
    (3, 'shipping', 'River Road 5', 'Hamburg', 'Hamburg', '20095', 'DE', TRUE),
    (4, 'billing', 'Garden Avenue 8', 'Frankfurt', 'Hesse', '60311', 'DE', TRUE),
    (4, 'shipping', 'Garden Avenue 8', 'Frankfurt', 'Hesse', '60311', 'DE', TRUE);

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
VALUES
    (1, 1, 2, 'ORD-1001', 'delivered', '2026-07-20 10:00:00', 'EUR', 1199.00, 100.00, 208.81, 0.00, 1307.81),
    (2, 3, 4, 'ORD-1002', 'shipped', '2026-07-22 14:30:00', 'EUR', 399.00, 0.00, 75.81, 5.00, 479.81),
    (3, 5, 6, 'ORD-1003', 'confirmed', '2026-07-24 09:15:00', 'EUR', 308.00, 20.00, 54.72, 5.00, 347.72);

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price,
    discount_amount,
    line_amount
)
VALUES
    (1, 1, 1, 1199.00, 100.00, 1099.00),
    (2, 4, 1, 399.00, 0.00, 399.00),
    (3, 5, 1, 249.00, 0.00, 249.00),
    (3, 6, 1, 59.00, 20.00, 39.00);

INSERT INTO payments (
    order_id,
    payment_reference,
    payment_method,
    payment_status,
    payment_amount,
    paid_at
)
VALUES
    (1, 'PAY-1001', 'card', 'paid', 1307.81, '2026-07-20 10:05:00'),
    (2, 'PAY-1002', 'paypal', 'paid', 479.81, '2026-07-22 14:35:00'),
    (3, 'PAY-1003', 'bank_transfer', 'authorized', 347.72, NULL);

INSERT INTO shipments (
    order_id,
    tracking_number,
    carrier_name,
    shipment_status,
    shipped_at,
    delivered_at
)
VALUES
    (1, 'TRK-1001', 'DHL', 'delivered', '2026-07-20 16:00:00', '2026-07-22 11:00:00'),
    (2, 'TRK-1002', 'DHL', 'in_transit', '2026-07-23 09:00:00', NULL),
    (3, NULL, NULL, 'pending', NULL, NULL);