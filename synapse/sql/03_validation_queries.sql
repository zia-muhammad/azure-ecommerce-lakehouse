USE ecommerce_gold;
GO

-- Row-count validation
SELECT COUNT(*) AS customer_rows
FROM dbo.dim_customer;

SELECT COUNT(*) AS product_rows
FROM dbo.dim_product;

SELECT COUNT(*) AS date_rows
FROM dbo.dim_date;

SELECT COUNT(*) AS fact_sales_rows
FROM dbo.fact_sales;
GO

-- Example analytical query
SELECT
    d.year,
    d.month_name,
    p.category_name,
    SUM(f.quantity) AS total_quantity,
    SUM(f.line_amount) AS sales_amount
FROM dbo.fact_sales f
JOIN dbo.dim_product p
    ON f.product_key = p.product_key
JOIN dbo.dim_date d
    ON f.date_key = d.date_key
GROUP BY
    d.year,
    d.month_name,
    p.category_name
ORDER BY
    d.year,
    MIN(d.month),
    p.category_name;
GO
