USE ecommerce_gold;
GO

CREATE OR ALTER VIEW dbo.dim_customer
AS
SELECT *
FROM OPENROWSET(
    BULK 'dim_customer',
    DATA_SOURCE = 'ecommerce_gold_storage',
    FORMAT = 'DELTA'
) AS rows;
GO

CREATE OR ALTER VIEW dbo.dim_product
AS
SELECT *
FROM OPENROWSET(
    BULK 'dim_product',
    DATA_SOURCE = 'ecommerce_gold_storage',
    FORMAT = 'DELTA'
) AS rows;
GO

CREATE OR ALTER VIEW dbo.dim_date
AS
SELECT *
FROM OPENROWSET(
    BULK 'dim_date',
    DATA_SOURCE = 'ecommerce_gold_storage',
    FORMAT = 'DELTA'
) AS rows;
GO

CREATE OR ALTER VIEW dbo.fact_sales
AS
SELECT *
FROM OPENROWSET(
    BULK 'fact_sales',
    DATA_SOURCE = 'ecommerce_gold_storage',
    FORMAT = 'DELTA'
) AS rows;
GO
