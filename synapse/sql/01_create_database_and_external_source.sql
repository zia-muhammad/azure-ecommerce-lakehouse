CREATE DATABASE ecommerce_gold;
GO

USE ecommerce_gold;
GO

CREATE EXTERNAL DATA SOURCE ecommerce_gold_storage
WITH (
    LOCATION = 'https://stecommercedevweu001.dfs.core.windows.net/gold'
);
GO
