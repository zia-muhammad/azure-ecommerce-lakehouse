/*
Purpose:
Creates the metadata, watermark, audit, error, and reconciliation
tables used by the Azure Data Factory ingestion framework.
*/

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'control'
)
BEGIN
    EXEC('CREATE SCHEMA control');
END;
GO

CREATE TABLE control.source_table_config
(
    source_table_config_id INT IDENTITY(1,1) NOT NULL,
    source_system          VARCHAR(100) NOT NULL,
    source_schema          VARCHAR(128) NOT NULL,
    source_table           VARCHAR(128) NOT NULL,
    primary_key_column     VARCHAR(128) NOT NULL,
    watermark_column       VARCHAR(128) NULL,
    load_type              VARCHAR(20) NOT NULL,
    source_query           NVARCHAR(2000) NULL,
    bronze_container       VARCHAR(63) NOT NULL
        CONSTRAINT df_source_config_container DEFAULT 'bronze',
    bronze_folder          VARCHAR(500) NOT NULL,
    is_active              BIT NOT NULL
        CONSTRAINT df_source_config_active DEFAULT 1,
    load_sequence          INT NOT NULL
        CONSTRAINT df_source_config_sequence DEFAULT 100,
    created_at             DATETIME2(6) NOT NULL
        CONSTRAINT df_source_config_created DEFAULT SYSUTCDATETIME(),
    updated_at             DATETIME2(6) NOT NULL
        CONSTRAINT df_source_config_updated DEFAULT SYSUTCDATETIME(),

    CONSTRAINT pk_source_table_config
        PRIMARY KEY (source_table_config_id),

    CONSTRAINT uq_source_table_config
        UNIQUE (source_system, source_schema, source_table),

    CONSTRAINT chk_source_config_load_type
        CHECK (load_type IN ('full', 'incremental'))
);
GO

CREATE TABLE control.pipeline_watermark
(
    source_table_config_id INT NOT NULL,
    last_watermark_value   DATETIME2(6) NULL,
    last_primary_key_value BIGINT NULL,
    last_successful_run_id VARCHAR(100) NULL,
    last_successful_at     DATETIME2(6) NULL,
    created_at             DATETIME2(6) NOT NULL
        CONSTRAINT df_watermark_created DEFAULT SYSUTCDATETIME(),
    updated_at             DATETIME2(6) NOT NULL
        CONSTRAINT df_watermark_updated DEFAULT SYSUTCDATETIME(),

    CONSTRAINT pk_pipeline_watermark
        PRIMARY KEY (source_table_config_id),

    CONSTRAINT fk_watermark_source_config
        FOREIGN KEY (source_table_config_id)
        REFERENCES control.source_table_config(source_table_config_id)
);
GO

CREATE TABLE control.pipeline_run
(
    pipeline_run_log_id    BIGINT IDENTITY(1,1) NOT NULL,
    pipeline_run_id        VARCHAR(100) NOT NULL,
    parent_pipeline_run_id VARCHAR(100) NULL,
    pipeline_name          VARCHAR(200) NOT NULL,
    source_table_config_id INT NULL,
    load_type              VARCHAR(20) NULL,
    watermark_start_value  DATETIME2(6) NULL,
    watermark_start_key    BIGINT NULL,
    watermark_end_value    DATETIME2(6) NULL,
    watermark_end_key      BIGINT NULL,
    started_at             DATETIME2(6) NOT NULL,
    completed_at           DATETIME2(6) NULL,
    rows_read              BIGINT NULL,
    rows_written           BIGINT NULL,
    files_written          INT NULL,
    run_status             VARCHAR(30) NOT NULL,
    error_message          NVARCHAR(MAX) NULL,
    created_at             DATETIME2(6) NOT NULL
        CONSTRAINT df_pipeline_run_created DEFAULT SYSUTCDATETIME(),

    CONSTRAINT pk_pipeline_run
        PRIMARY KEY (pipeline_run_log_id),

    CONSTRAINT fk_pipeline_run_source_config
        FOREIGN KEY (source_table_config_id)
        REFERENCES control.source_table_config(source_table_config_id),

    CONSTRAINT chk_pipeline_run_status
        CHECK (
            run_status IN (
                'Started',
                'Succeeded',
                'Failed',
                'Skipped'
            )
        )
);
GO

CREATE TABLE control.pipeline_error
(
    pipeline_error_id      BIGINT IDENTITY(1,1) NOT NULL,
    pipeline_run_id        VARCHAR(100) NOT NULL,
    pipeline_name          VARCHAR(200) NOT NULL,
    activity_name          VARCHAR(200) NULL,
    source_table_config_id INT NULL,
    error_code             VARCHAR(100) NULL,
    error_type             VARCHAR(100) NULL,
    error_message          NVARCHAR(MAX) NOT NULL,
    error_details          NVARCHAR(MAX) NULL,
    occurred_at            DATETIME2(6) NOT NULL
        CONSTRAINT df_pipeline_error_occurred DEFAULT SYSUTCDATETIME(),

    CONSTRAINT pk_pipeline_error
        PRIMARY KEY (pipeline_error_id),

    CONSTRAINT fk_pipeline_error_source_config
        FOREIGN KEY (source_table_config_id)
        REFERENCES control.source_table_config(source_table_config_id)
);
GO

CREATE TABLE control.data_reconciliation
(
    reconciliation_id      BIGINT IDENTITY(1,1) NOT NULL,
    pipeline_run_id        VARCHAR(100) NOT NULL,
    source_table_config_id INT NOT NULL,
    reconciliation_stage   VARCHAR(50) NOT NULL,
    source_row_count       BIGINT NULL,
    target_row_count       BIGINT NULL,
    reconciliation_status  VARCHAR(20) NOT NULL,
    checked_at             DATETIME2(6) NOT NULL
        CONSTRAINT df_reconciliation_checked DEFAULT SYSUTCDATETIME(),

    CONSTRAINT pk_data_reconciliation
        PRIMARY KEY (reconciliation_id),

    CONSTRAINT fk_reconciliation_source_config
        FOREIGN KEY (source_table_config_id)
        REFERENCES control.source_table_config(source_table_config_id),

    CONSTRAINT chk_reconciliation_status
        CHECK (
            reconciliation_status IN (
                'Passed',
                'Failed',
                'Warning'
            )
        )
);
GO