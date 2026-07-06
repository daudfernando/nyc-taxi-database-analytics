-- 04_data_quality.sql
-- Satu trip dapat memiliki beberapa issue dengan severity error atau warning.

CREATE TABLE IF NOT EXISTS silver.data_quality_issues (
    trip_id UUID NOT NULL,
    source_file TEXT NOT NULL,
    source_row_number BIGINT NOT NULL,
    error_type TEXT NOT NULL,
    severity TEXT NOT NULL CHECK (severity IN ('error', 'warning')),
    offending_column TEXT NOT NULL,
    offending_value TEXT,
    rule_description TEXT NOT NULL,
    detected_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    pipeline_run_id BIGINT NOT NULL REFERENCES audit.pipeline_run(run_id),
    PRIMARY KEY (source_file, source_row_number, error_type)
);

CREATE INDEX IF NOT EXISTS idx_quality_issue_type
    ON silver.data_quality_issues (severity, error_type);

CREATE INDEX IF NOT EXISTS idx_quality_issue_error_trip
    ON silver.data_quality_issues (source_file, source_row_number)
    WHERE severity = 'error';
