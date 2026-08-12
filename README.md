# Azure E-Commerce Lakehouse

An end-to-end Azure data engineering project that ingests transactional e-commerce data from Azure MySQL, processes it through Bronze, Silver, and Gold layers, and exposes analytics-ready data through Azure Synapse Serverless SQL.

## Architecture

```text
Azure MySQL
    ↓
Azure Data Factory
    ↓
ADLS Gen2 Bronze
    ↓
Azure Databricks / PySpark
    ↓
Silver Delta Tables
    ↓
Gold Star Schema
    ↓
Azure Synapse Serverless SQL
```

The complete workflow is orchestrated by Azure Data Factory and can run automatically on a daily schedule.

## Azure Services

* Azure Database for MySQL Flexible Server
* Azure Data Factory
* Azure Data Lake Storage Gen2
* Azure Databricks
* Delta Lake
* Azure Synapse Analytics Serverless SQL
* Azure Key Vault
* Azure SQL Database for pipeline control and audit logging

## Key Features

* Metadata-driven incremental ingestion from MySQL
* Watermark-based change detection
* Bronze raw data storage in ADLS
* PySpark transformations in Databricks
* Delta Lake `MERGE` processing in Silver
* Data quality and duplicate checks
* Gold dimensional model
* Automated Databricks job dependencies
* ADF end-to-end orchestration
* Scheduled daily pipeline execution
* Failure logging to a control database
* Secrets stored in Azure Key Vault
* Synapse Serverless SQL views over Gold Delta tables

## Gold Data Model

The analytical layer uses a simple star schema:

```text
                 dim_customer
                      |
dim_product ----- fact_sales ----- dim_date
```

`fact_sales` uses one row per order item and contains line-level measures such as quantity, unit price, discount amount, and line amount.

## Repository Structure

```text
azure-ecommerce-lakehouse/
├── adf/
│   ├── datasets/
│   ├── linked-services/
│   ├── pipelines/
│   └── triggers/
├── databricks/
│   ├── silver/
│   └── gold/
├── database/
│   ├── mysql/
│   └── control-db/
├── docs/
├── infrastructure/
├── scripts/
├── synapse/
│   └── sql/
├── .gitignore
├── LICENSE
└── README.md
```

## How It Works

Azure Data Factory incrementally reads source tables from Azure MySQL and lands them in the Bronze layer in ADLS.

ADF then triggers a Databricks job. Silver notebooks process source tables in parallel, clean and deduplicate the data, and merge changes into Delta tables.

After Silver succeeds, Gold dimension notebooks create the analytical dimensions. `fact_sales` runs after the required dimensions are ready, followed by Gold validation.

Azure Synapse Serverless SQL exposes the Gold Delta tables through SQL views for analytics.

## Automation

The main orchestration flow is:

```text
Daily Schedule Trigger
        ↓
pl_ecommerce_end_to_end
        ↓
pl_ingest_mysql_to_bronze
        ↓
job_ecommerce_lakehouse
        ↓
Silver Processing
        ↓
Gold Dimensions
        ↓
fact_sales
        ↓
Gold Validation
```

Failures are logged into the Azure SQL control database for monitoring and troubleshooting.

## Security

Credentials are not stored directly in pipeline definitions or source code.

Sensitive values such as database passwords and the Databricks access token are stored in Azure Key Vault and referenced by Azure Data Factory linked services.

Local environment values are excluded from Git using `.gitignore`.

## Result

The project was validated with real incremental source changes. A customer update made in Azure MySQL was automatically ingested by ADF, merged into Silver, propagated to Gold, and became immediately visible through the Synapse Serverless SQL views.

