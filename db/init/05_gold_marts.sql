-- 05_gold_marts.sql
-- Gold physical marts untuk query analitik berulang.

CREATE TABLE IF NOT EXISTS gold.daily_trip_summary (
    pickup_date DATE PRIMARY KEY,
    total_trips BIGINT NOT NULL,
    total_revenue NUMERIC(18, 2) NOT NULL,
    average_revenue NUMERIC(18, 4) NOT NULL,
    average_fare NUMERIC(18, 4) NOT NULL,
    average_tip NUMERIC(18, 4) NOT NULL,
    average_distance NUMERIC(18, 4) NOT NULL,
    average_duration NUMERIC(18, 4) NOT NULL,
    refreshed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS gold.zone_performance_summary (
    location_id INTEGER PRIMARY KEY REFERENCES silver.taxi_zones(location_id),
    borough TEXT NOT NULL,
    zone TEXT NOT NULL,
    total_pickup_trips BIGINT NOT NULL,
    total_dropoff_trips BIGINT NOT NULL,
    total_revenue NUMERIC(18, 2) NOT NULL,
    average_fare NUMERIC(18, 4) NOT NULL,
    average_tip NUMERIC(18, 4) NOT NULL,
    refreshed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS gold.payment_behavior_summary (
    payment_type_label TEXT PRIMARY KEY,
    total_trips BIGINT NOT NULL,
    total_revenue NUMERIC(18, 2) NOT NULL,
    average_fare NUMERIC(18, 4) NOT NULL,
    average_tip NUMERIC(18, 4) NOT NULL,
    refreshed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS gold.route_performance_summary (
    pu_location_id INTEGER NOT NULL REFERENCES silver.taxi_zones(location_id),
    do_location_id INTEGER NOT NULL REFERENCES silver.taxi_zones(location_id),
    pickup_borough TEXT NOT NULL,
    pickup_zone TEXT NOT NULL,
    dropoff_borough TEXT NOT NULL,
    dropoff_zone TEXT NOT NULL,
    total_trips BIGINT NOT NULL,
    total_revenue NUMERIC(18, 2) NOT NULL,
    average_duration NUMERIC(18, 4) NOT NULL,
    refreshed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (pu_location_id, do_location_id)
);

CREATE INDEX IF NOT EXISTS idx_gold_zone_revenue
    ON gold.zone_performance_summary (total_revenue DESC);

CREATE INDEX IF NOT EXISTS idx_gold_route_trips
    ON gold.route_performance_summary (total_trips DESC);
