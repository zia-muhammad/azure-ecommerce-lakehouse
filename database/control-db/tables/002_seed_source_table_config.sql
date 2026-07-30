INSERT INTO control.source_table_config
(
    source_system,
    source_schema,
    source_table,
    primary_key_column,
    watermark_column,
    load_type,
    bronze_container,
    bronze_folder,
    load_sequence
)
VALUES
('mysql', 'ecommerce', 'categories',  'category_id',   'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=categories', 10),
('mysql', 'ecommerce', 'customers',   'customer_id',   'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=customers', 20),
('mysql', 'ecommerce', 'addresses',   'address_id',    'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=addresses', 30),
('mysql', 'ecommerce', 'products',    'product_id',    'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=products', 40),
('mysql', 'ecommerce', 'inventory',   'inventory_id',  'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=inventory', 50),
('mysql', 'ecommerce', 'orders',      'order_id',      'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=orders', 60),
('mysql', 'ecommerce', 'order_items', 'order_item_id', 'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=order_items', 70),
('mysql', 'ecommerce', 'payments',    'payment_id',    'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=payments', 80),
('mysql', 'ecommerce', 'shipments',   'shipment_id',   'updated_at', 'incremental', 'bronze', 'source=mysql/schema=ecommerce/table=shipments', 90);
GO

INSERT INTO control.pipeline_watermark
(
    source_table_config_id,
    last_watermark_value,
    last_primary_key_value
)
SELECT
    source_table_config_id,
    CAST('1900-01-01T00:00:00' AS DATETIME2(6)),
    0
FROM control.source_table_config;
GO