-- 03_silver_transform.sql
-- Tabel Silver bersih. Pengisian dilakukan oleh silver.refresh_silver().

CREATE TABLE IF NOT EXISTS silver.taxi_zones (
    location_id INTEGER PRIMARY KEY,
    borough TEXT NOT NULL,
    zone TEXT NOT NULL,
    service_zone TEXT NOT NULL,
    source_file TEXT NOT NULL,
    refreshed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Nama zone sumber tidak selalu unik di dalam borough; LocationID adalah key.
ALTER TABLE silver.taxi_zones
    DROP CONSTRAINT IF EXISTS taxi_zones_borough_zone_key;

CREATE TABLE IF NOT EXISTS silver.taxi_trips_cleaned (
    trip_id UUID PRIMARY KEY,
    source_file TEXT NOT NULL,
    source_row_number BIGINT NOT NULL CHECK (source_row_number > 0),
    vendor_id INTEGER,
    tpep_pickup_datetime TIMESTAMP NOT NULL,
    tpep_dropoff_datetime TIMESTAMP NOT NULL,
    passenger_count DOUBLE PRECISION CHECK (
        passenger_count IS NULL OR passenger_count >= 0
    ),
    trip_distance DOUBLE PRECISION NOT NULL CHECK (trip_distance > 0),
    ratecode_id DOUBLE PRECISION,
    store_and_fwd_flag TEXT,
    store_and_fwd_flag_label TEXT NOT NULL,
    pu_location_id INTEGER NOT NULL
        REFERENCES silver.taxi_zones(location_id),
    do_location_id INTEGER NOT NULL
        REFERENCES silver.taxi_zones(location_id),
    payment_type INTEGER,
    payment_type_label TEXT NOT NULL,
    fare_amount DOUBLE PRECISION NOT NULL CHECK (fare_amount >= 0),
    extra DOUBLE PRECISION,
    mta_tax DOUBLE PRECISION,
    tip_amount DOUBLE PRECISION,
    tolls_amount DOUBLE PRECISION,
    improvement_surcharge DOUBLE PRECISION,
    total_amount DOUBLE PRECISION NOT NULL CHECK (total_amount >= 0),
    congestion_surcharge DOUBLE PRECISION,
    airport_fee DOUBLE PRECISION,
    cbd_congestion_fee DOUBLE PRECISION,
    trip_duration_minutes DOUBLE PRECISION NOT NULL
        CHECK (trip_duration_minutes > 0),
    pickup_date DATE NOT NULL CHECK (
        pickup_date >= DATE '2026-01-01'
        AND pickup_date < DATE '2026-02-01'
    ),
    pickup_hour SMALLINT NOT NULL CHECK (pickup_hour BETWEEN 0 AND 23),
    pickup_day_name TEXT NOT NULL,
    is_weekend BOOLEAN NOT NULL,
    time_period TEXT NOT NULL CHECK (
        time_period IN (
            'Late Night', 'Morning', 'Afternoon', 'Evening Rush', 'Night'
        )
    ),
    refreshed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (source_file, source_row_number)
);

CREATE INDEX IF NOT EXISTS idx_silver_trip_pickup_date
    ON silver.taxi_trips_cleaned (pickup_date, pickup_hour);

CREATE INDEX IF NOT EXISTS idx_silver_trip_pickup_zone
    ON silver.taxi_trips_cleaned (pu_location_id);

CREATE INDEX IF NOT EXISTS idx_silver_trip_dropoff_zone
    ON silver.taxi_trips_cleaned (do_location_id);

CREATE INDEX IF NOT EXISTS idx_silver_trip_payment
    ON silver.taxi_trips_cleaned (payment_type_label);
