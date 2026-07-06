-- 01_schema.sql
-- Schema medallion dan tabel audit pipeline.

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
CREATE SCHEMA IF NOT EXISTS audit;

CREATE TABLE IF NOT EXISTS audit.pipeline_run (
    run_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    started_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    completed_at TIMESTAMPTZ,
    status TEXT NOT NULL CHECK (status IN ('running', 'success', 'failed')),
    current_stage TEXT NOT NULL,
    message TEXT,
    row_counts JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE IF NOT EXISTS audit.load_audit (
    load_audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    run_id BIGINT NOT NULL REFERENCES audit.pipeline_run(run_id),
    source_file TEXT NOT NULL,
    target_table TEXT NOT NULL,
    started_at TIMESTAMPTZ NOT NULL,
    completed_at TIMESTAMPTZ NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('success', 'failed', 'skipped')),
    rows_read BIGINT NOT NULL CHECK (rows_read >= 0),
    rows_loaded BIGINT NOT NULL CHECK (rows_loaded >= 0),
    rows_rejected BIGINT NOT NULL CHECK (rows_rejected >= 0),
    duration_seconds DOUBLE PRECISION NOT NULL CHECK (duration_seconds >= 0),
    message TEXT
);

CREATE INDEX IF NOT EXISTS idx_pipeline_run_status
    ON audit.pipeline_run (status, started_at DESC);

CREATE INDEX IF NOT EXISTS idx_load_audit_run
    ON audit.load_audit (run_id, target_table);
