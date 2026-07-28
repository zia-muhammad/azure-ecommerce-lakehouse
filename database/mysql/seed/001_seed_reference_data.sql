USE ecommerce;

INSERT INTO categories (
    parent_category_id,
    category_name,
    category_description
)
VALUES
    (NULL, 'Electronics', 'Electronic devices and accessories'),
    (NULL, 'Home and Kitchen', 'Home and kitchen products'),
    (NULL, 'Books', 'Printed and digital books'),
    (1, 'Laptops', 'Laptop computers'),
    (1, 'Mobile Phones', 'Smartphones and mobile devices'),
    (2, 'Kitchen Appliances', 'Small and large kitchen appliances');

INSERT INTO products (
    category_id,
    sku,
    product_name,
    product_description,
    unit_price,
    unit_cost,
    product_status
)
VALUES
    (4, 'LAP-001', 'Ultrabook 14', 'Lightweight 14-inch laptop', 1199.00, 820.00, 'active'),
    (4, 'LAP-002', 'Business Laptop 15', 'Business-focused 15-inch laptop', 1399.00, 950.00, 'active'),
    (5, 'PHN-001', 'Smartphone Pro', 'Premium smartphone', 999.00, 650.00, 'active'),
    (5, 'PHN-002', 'Smartphone Lite', 'Entry-level smartphone', 399.00, 240.00, 'active'),
    (6, 'KIT-001', 'Coffee Machine', 'Automatic coffee machine', 249.00, 140.00, 'active'),
    (3, 'BOK-001', 'Data Engineering Fundamentals', 'Introductory data engineering book', 59.00, 20.00, 'active');

INSERT INTO inventory (
    product_id,
    warehouse_code,
    quantity_on_hand,
    reorder_level
)
VALUES
    (1, 'BER-01', 40, 10),
    (2, 'BER-01', 25, 8),
    (3, 'BER-01', 60, 15),
    (4, 'BER-01', 100, 20),
    (5, 'BER-01', 35, 10),
    (6, 'BER-01', 200, 30);