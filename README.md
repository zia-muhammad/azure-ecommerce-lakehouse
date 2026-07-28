
# Add an initial README

```markdown
# Metadata-Driven Azure E-Commerce Lakehouse

An end-to-end Azure data engineering portfolio project that demonstrates full and incremental ingestion from MySQL, medallion architecture, data-quality processing, Delta Lake, dimensional modelling and analytical reporting.

## Project Status

Current phase: Sprint 0 — Discovery and local development setup.

## Planned Architecture

```text
MySQL
  |
  v
Azure Data Factory
  |
  v
ADLS Gen2 Bronze
  |
  v
PySpark / Databricks
  |
  v
Delta Silver
  |
  v
Delta Gold
  |
  v
Synapse Serverless SQL
  |
  v
Power BI