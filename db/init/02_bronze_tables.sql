-- 02_bronze_tables.sql
-- Bronze mempertahankan struktur sumber dan identitas baris deterministik.

CREATE TABLE IF NOT EXISTS bronze.raw_taxi_zones (
    location_id INTEGER PRIMARY KEY,
    borough TEXT,
    zone TEXT,
    service_zone TEXT,
    source_file TEXT NOT NULL,
    loaded_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.raw_taxi_trips (
    source_file TEXT NOT NULL,
    source_row_number BIGINT NOT NULL CHECK (source_row_number > 0),
    vendor_id INTEGER,
    tpep_pickup_datetime TIMESTAMP,
    tpep_dropoff_datetime TIMESTAMP,
    passenger_count DOUBLE PRECISION,
    trip_distance DOUBLE PRECISION,
    ratecode_id DOUBLE PRECISION,
    store_and_fwd_flag TEXT,
    pu_location_id INTEGER,
    do_location_id INTEGER,
    payment_type INTEGER,
    fare_amount DOUBLE PRECISION,
    extra DOUBLE PRECISION,
    mta_tax DOUBLE PRECISION,
    tip_amount DOUBLE PRECISION,
    tolls_amount DOUBLE PRECISION,
    improvement_surcharge DOUBLE PRECISION,
    total_amount DOUBLE PRECISION,
    congestion_surcharge DOUBLE PRECISION,
    airport_fee DOUBLE PRECISION,
    cbd_congestion_fee DOUBLE PRECISION,
    loaded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (source_file, source_row_number)
);

CREATE INDEX IF NOT EXISTS idx_bronze_trip_pickup
    ON bronze.raw_taxi_trips (tpep_pickup_datetime);

CREATE INDEX IF NOT EXISTS idx_bronze_trip_locations
    ON bronze.raw_taxi_trips (pu_location_id, do_location_id);
