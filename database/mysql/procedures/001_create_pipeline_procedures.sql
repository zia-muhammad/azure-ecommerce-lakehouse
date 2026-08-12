/*
Purpose:
Creates stored procedures used by Azure Data Factory to manage
pipeline execution, watermarks, errors, and reconciliation.
*/

-- =========================================================
-- 1. Start pipeline run
-- =========================================================

CREATE OR ALTER PROCEDURE control.usp_pipeline_run_start
    @pipeline_run_id        VARCHAR(100),
    @parent_pipeline_run_id VARCHAR(100) = NULL,
    @pipeline_name          VARCHAR(200),
    @source_table_config_id INT = NULL,
    @load_type              VARCHAR(20) = NULL,
    @watermark_start_value  DATETIME2(6) = NULL,
    @watermark_start_key    BIGINT = NULL,
    @watermark_end_value    DATETIME2(6) = NULL,
    @watermark_end_key      BIGINT = NULL,
    @started_at             DATETIME2(6)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO control.pipeline_run
    (
        pipeline_run_id,
        parent_pipeline_run_id,
        pipeline_name,
        source_table_config_id,
        load_type,
        watermark_start_value,
        watermark_start_key,
        watermark_end_value,
        watermark_end_key,
        started_at,
        run_status
    )
    VALUES
    (
        @pipeline_run_id,
        @parent_pipeline_run_id,
        @pipeline_name,
        @source_table_config_id,
        @load_type,
        @watermark_start_value,
        @watermark_start_key,
        @watermark_end_value,
        @watermark_end_key,
        @started_at,
        'Started'
    );
END;
GO


-- =========================================================
-- 2. Mark pipeline run successful
-- =========================================================

CREATE OR ALTER PROCEDURE control.usp_pipeline_run_success
    @pipeline_run_id VARCHAR(100),
    @rows_read       BIGINT = NULL,
    @rows_written    BIGINT = NULL,
    @files_written   INT = NULL,
    @completed_at    DATETIME2(6)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE control.pipeline_run
    SET
        completed_at = @completed_at,
        rows_read = @rows_read,
        rows_written = @rows_written,
        files_written = @files_written,
        run_status = 'Succeeded',
        error_message = NULL
    WHERE pipeline_run_id = @pipeline_run_id
      AND run_status = 'Started';
END;
GO


-- =========================================================
-- 3. Mark pipeline run failed
-- =========================================================

CREATE OR ALTER PROCEDURE control.usp_pipeline_run_failure
    @pipeline_run_id VARCHAR(100),
    @completed_at    DATETIME2(6),
    @error_message   NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE control.pipeline_run
    SET
        completed_at = @completed_at,
        run_status = 'Failed',
        error_message = @error_message
    WHERE pipeline_run_id = @pipeline_run_id
      AND run_status = 'Started';
END;
GO


-- =========================================================
-- 4. Log detailed pipeline error
-- =========================================================

CREATE OR ALTER PROCEDURE control.usp_pipeline_error_log
    @pipeline_run_id        VARCHAR(100),
    @pipeline_name          VARCHAR(200),
    @activity_name          VARCHAR(200) = NULL,
    @source_table_config_id INT = NULL,
    @error_code             VARCHAR(100) = NULL,
    @error_type             VARCHAR(100) = NULL,
    @error_message          NVARCHAR(MAX),
    @error_details          NVARCHAR(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO control.pipeline_error
    (
        pipeline_run_id,
        pipeline_name,
        activity_name,
        source_table_config_id,
        error_code,
        error_type,
        error_message,
        error_details
    )
    VALUES
    (
        @pipeline_run_id,
        @pipeline_name,
        @activity_name,
        @source_table_config_id,
        @error_code,
        @error_type,
        @error_message,
        @error_details
    );
END;
GO


-- =========================================================
-- 5. Update watermark after successful processing
-- =========================================================

CREATE OR ALTER PROCEDURE control.usp_watermark_update
    @source_table_config_id INT,
    @new_watermark_value    DATETIME2(6),
    @new_primary_key_value  BIGINT,
    @pipeline_run_id        VARCHAR(100),
    @successful_at          DATETIME2(6)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE control.pipeline_watermark
    SET
        last_watermark_value = @new_watermark_value,
        last_primary_key_value = @new_primary_key_value,
        last_successful_run_id = @pipeline_run_id,
        last_successful_at = @successful_at,
        updated_at = SYSUTCDATETIME()
    WHERE source_table_config_id = @source_table_config_id;
END;
GO


-- =========================================================
-- 6. Log reconciliation
-- =========================================================

CREATE OR ALTER PROCEDURE control.usp_reconciliation_log
    @pipeline_run_id         VARCHAR(100),
    @source_table_config_id  INT,
    @reconciliation_stage    VARCHAR(50),
    @source_row_count        BIGINT,
    @target_row_count        BIGINT,
    @reconciliation_status   VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO control.data_reconciliation
    (
        pipeline_run_id,
        source_table_config_id,
        reconciliation_stage,
        source_row_count,
        target_row_count,
        reconciliation_status
    )
    VALUES
    (
        @pipeline_run_id,
        @source_table_config_id,
        @reconciliation_stage,
        @source_row_count,
        @target_row_count,
        @reconciliation_status
    );
END;
GO