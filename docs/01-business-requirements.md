# Business Requirements

## 1. Project Overview

This project implements an end-to-end Azure data engineering platform for a fictional e-commerce company.

The company currently stores operational data in MySQL. Business reporting is performed directly against the operational database or through manually exported files.

The objective is to build a secure, scalable, metadata-driven and incremental analytical platform using Azure services.

## 2. Business Problem

The current reporting process has the following problems:

- Reports place additional workload on the operational MySQL database.
- Data extraction is manual and inconsistent.
- Reports may show different numbers for the same business metric.
- Historical changes to customer and product information are not preserved.
- Full data exports are inefficient as data volume increases.
- Pipeline failures are not centrally logged.
- There is no trusted analytical data model.
- Data lineage and reconciliation are limited.

## 3. Business Objectives

The platform must:

1. Extract data from the MySQL source system.
2. Support initial and incremental data loads.
3. Preserve raw source data for auditing and reprocessing.
4. Clean, validate and standardize source data.
5. Create reusable Silver-layer datasets.
6. Build a dimensional Gold-layer data warehouse.
7. Preserve selected historical changes using Slowly Changing Dimensions.
8. Expose trusted analytical datasets for reporting.
9. Provide pipeline monitoring and failure logging.
10. Support repeatable deployment and GitHub-based documentation.

## 4. Business Use Cases

The platform should support analysis of:

- Total revenue
- Revenue by day, month and year
- Revenue by product and category
- Revenue by customer
- Revenue by country and city
- Number of orders
- Average order value
- Product quantities sold
- Payment status
- Shipment status
- New and returning customers
- Best-selling products
- Cancelled and refunded orders

## 5. Stakeholders

### Business Stakeholders

- Sales Manager
- Finance Manager
- Operations Manager
- Product Manager
- Executive Management

### Technical Stakeholders

- Data Engineer
- Analytics Engineer
- Data Analyst
- Cloud Administrator
- Security Engineer
- Source-System Owner

## 6. Functional Requirements

### FR-01: Source Ingestion

The platform must ingest data from MySQL tables.

### FR-02: Initial Load

The platform must support loading all existing source records during the first execution.

### FR-03: Incremental Load

The platform must load only new and changed records after the initial load.

### FR-04: Metadata-Driven Processing

Source-table processing must be controlled through configuration metadata rather than separate pipelines for every table.

### FR-05: Raw Data Preservation

Raw ingestion batches must be stored in the Bronze layer and remain available for replay and auditing.

### FR-06: Data Validation

The platform must validate required fields, primary keys, data types and important business rules.

### FR-07: Invalid Record Handling

Invalid records must be separated into a quarantine area instead of silently discarded.

### FR-08: Deduplication

The Silver layer must prevent duplicate business records.

### FR-09: Update Processing

Changed source records must update the appropriate Silver-layer records.

### FR-10: Delete Handling

The design must support soft deletes and document how hard deletes would be detected.

### FR-11: Dimensional Modelling

The Gold layer must contain dimensions and facts suitable for analytical reporting.

### FR-12: Historical Tracking

Selected dimension changes must be stored using Slowly Changing Dimension Type 2.

### FR-13: Audit Logging

Each pipeline run must record status, timestamps, row counts and error details.

### FR-14: Reconciliation

The platform must compare source and target row counts for important processing stages.

### FR-15: Reporting

The Gold layer must be accessible through a SQL-serving layer for Power BI reporting.

## 7. Non-Functional Requirements

### Security

- Secrets must not be committed to GitHub.
- Azure Key Vault should store sensitive credentials.
- Managed identities should be preferred where supported.
- Services should use least-privilege access.
- Public access should be restricted where practical.

### Reliability

- A failed load must not advance the watermark.
- Pipeline runs must be restartable.
- Reprocessing a batch must not corrupt the target.
- Retry and timeout settings must be configured.

### Performance

- Incremental extraction must reduce unnecessary source reads.
- Large tables should support partitioned processing when required.
- Analytical queries must not run against the operational source.

### Scalability

- New source tables should be onboarded primarily through metadata.
- Storage paths must support growing data volume.
- Transformations should support parallel execution where appropriate.

### Maintainability

- SQL, notebooks and infrastructure definitions must be version-controlled.
- Naming conventions must be consistent.
- Important design decisions must be documented.
- Reusable code should be preferred over duplicated logic.

### Observability

- Pipeline status must be visible.
- Row counts and processing durations must be recorded.
- Failures must contain useful diagnostic information.

### Cost Control

- Azure resources must be sized for a learning environment.
- Compute resources must be stopped when not in use.
- Budget alerts should be configured.
- Expensive services should be introduced only when needed.

## 8. Initial Service-Level Targets

For the portfolio implementation:

- Pipeline frequency: once per day or on demand
- Maximum expected source data: fewer than one million rows
- Expected daily change volume: fewer than ten thousand rows
- Data freshness target: within 24 hours
- Recovery objective: rerun the failed table or batch
- Retention of Bronze batches: duration of the learning project

These targets are intentionally small for the Azure trial account but the design should explain how it can scale.

## 9. Out of Scope for the First Version

The following items are not required in the first release:

- Real-time streaming
- Multi-region disaster recovery
- Petabyte-scale data processing
- Advanced machine-learning workloads
- Production-grade enterprise networking
- Full transaction-log-based CDC
- Multiple source systems

These may be discussed as future improvements.

## 10. Success Criteria

The project is successful when:

1. Source data can be loaded from MySQL into Azure.
2. A second execution loads only new or changed records.
3. Failed processing does not incorrectly advance the checkpoint.
4. Bronze data remains available for replay.
5. Silver data is clean, typed and deduplicated.
6. Gold data follows a dimensional model.
7. Source and target results can be reconciled.
8. A Power BI report can query trusted Gold-layer data.
9. The full solution is documented in GitHub.
10. The architecture can be clearly explained during an interview.