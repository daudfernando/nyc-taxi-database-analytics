-- 06_views.sql
-- Reusable views untuk analyst.

CREATE OR REPLACE VIEW gold.vw_trip_enriched AS
SELECT
    trip.trip_id,
    trip.tpep_pickup_datetime,
    trip.tpep_dropoff_datetime,
    trip.passenger_count,
    trip.trip_distance,
    trip.fare_amount,
    trip.tip_amount,
    trip.total_amount,
    trip.trip_duration_minutes,
    trip.pickup_date,
    trip.pickup_hour,
    trip.pickup_day_name,
    trip.is_weekend,
    trip.time_period,
    trip.payment_type_label,
    trip.store_and_fwd_flag_label,
    trip.pu_location_id,
    pickup.borough AS pickup_borough,
    pickup.zone AS pickup_zone,
    pickup.service_zone AS pickup_service_zone,
    trip.do_location_id,
    dropoff.borough AS dropoff_borough,
    dropoff.zone AS dropoff_zone,
    dropoff.service_zone AS dropoff_service_zone
FROM silver.taxi_trips_cleaned AS trip
JOIN silver.taxi_zones AS pickup
  ON pickup.location_id = trip.pu_location_id
JOIN silver.taxi_zones AS dropoff
  ON dropoff.location_id = trip.do_location_id;

CREATE OR REPLACE VIEW gold.vw_daily_trip_summary AS
SELECT *
FROM gold.daily_trip_summary;

CREATE OR REPLACE VIEW gold.vw_zone_performance AS
SELECT *
FROM gold.zone_performance_summary;

CREATE OR REPLACE VIEW gold.vw_payment_behavior AS
SELECT *
FROM gold.payment_behavior_summary;

CREATE OR REPLACE VIEW gold.vw_route_performance AS
SELECT *
FROM gold.route_performance_summary;
