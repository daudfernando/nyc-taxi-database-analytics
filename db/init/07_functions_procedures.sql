-- 07_functions_procedures.sql
-- Idempotent refresh functions untuk Silver dan Gold.

CREATE OR REPLACE FUNCTION silver.refresh_silver(p_run_id BIGINT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    TRUNCATE TABLE silver.data_quality_issues;
    TRUNCATE TABLE silver.taxi_trips_cleaned;

    INSERT INTO silver.taxi_zones (
        location_id, borough, zone, service_zone, source_file, refreshed_at
    )
    SELECT
        location_id,
        COALESCE(NULLIF(borough, ''), 'Unknown'),
        COALESCE(NULLIF(zone, ''), 'Unknown'),
        COALESCE(NULLIF(service_zone, ''), 'Unknown'),
        source_file,
        now()
    FROM bronze.raw_taxi_zones
    ON CONFLICT (location_id) DO UPDATE SET
        borough = EXCLUDED.borough,
        zone = EXCLUDED.zone,
        service_zone = EXCLUDED.service_zone,
        source_file = EXCLUDED.source_file,
        refreshed_at = now();

    INSERT INTO silver.data_quality_issues (
        trip_id,
        source_file,
        source_row_number,
        error_type,
        severity,
        offending_column,
        offending_value,
        rule_description,
        pipeline_run_id
    )
    SELECT
        md5(trip.source_file || ':' || trip.source_row_number::text)::uuid,
        trip.source_file,
        trip.source_row_number,
        issue.error_type,
        issue.severity,
        issue.offending_column,
        issue.offending_value,
        issue.rule_description,
        p_run_id
    FROM bronze.raw_taxi_trips AS trip
    CROSS JOIN LATERAL (
        VALUES
        (
            CASE WHEN
                trip.tpep_pickup_datetime IS NULL
                OR trip.tpep_dropoff_datetime IS NULL
                OR trip.tpep_pickup_datetime >= trip.tpep_dropoff_datetime
            THEN 'duration_invalid' END,
            'error',
            'tpep_pickup_datetime,tpep_dropoff_datetime',
            concat_ws(' -> ', trip.tpep_pickup_datetime, trip.tpep_dropoff_datetime),
            'Pickup dan dropoff wajib terisi serta pickup harus sebelum dropoff.'
        ),
        (
            CASE WHEN trip.trip_distance IS NULL OR trip.trip_distance <= 0
            THEN 'distance_invalid' END,
            'error',
            'trip_distance',
            trip.trip_distance::text,
            'Trip distance wajib lebih besar dari nol.'
        ),
        (
            CASE WHEN trip.fare_amount IS NULL OR trip.fare_amount < 0
            THEN 'fare_invalid' END,
            'error',
            'fare_amount',
            trip.fare_amount::text,
            'Fare amount wajib terisi dan tidak negatif.'
        ),
        (
            CASE WHEN trip.total_amount IS NULL OR trip.total_amount < 0
            THEN 'total_amount_invalid' END,
            'error',
            'total_amount',
            trip.total_amount::text,
            'Total amount wajib terisi dan tidak negatif.'
        ),
        (
            CASE WHEN
                trip.tpep_pickup_datetime < TIMESTAMP '2026-01-01'
                OR trip.tpep_pickup_datetime >= TIMESTAMP '2026-02-01'
            THEN 'pickup_outside_january_2026' END,
            'error',
            'tpep_pickup_datetime',
            trip.tpep_pickup_datetime::text,
            'Pickup harus berada pada Januari 2026.'
        ),
        (
            CASE WHEN NOT EXISTS (
                SELECT 1 FROM bronze.raw_taxi_zones AS zone
                WHERE zone.location_id = trip.pu_location_id
            ) THEN 'pickup_location_unmapped' END,
            'error',
            'pu_location_id',
            trip.pu_location_id::text,
            'Pickup location harus ditemukan pada zone lookup.'
        ),
        (
            CASE WHEN NOT EXISTS (
                SELECT 1 FROM bronze.raw_taxi_zones AS zone
                WHERE zone.location_id = trip.do_location_id
            ) THEN 'dropoff_location_unmapped' END,
            'error',
            'do_location_id',
            trip.do_location_id::text,
            'Dropoff location harus ditemukan pada zone lookup.'
        ),
        (
            CASE WHEN trip.passenger_count IS NULL
            THEN 'passenger_count_missing' END,
            'warning',
            'passenger_count',
            NULL,
            'Passenger count kosong dan dipertahankan sebagai warning.'
        ),
        (
            CASE WHEN trip.passenger_count = 0
            THEN 'passenger_count_zero' END,
            'warning',
            'passenger_count',
            trip.passenger_count::text,
            'Passenger count nol perlu ditinjau.'
        ),
        (
            CASE WHEN trip.passenger_count < 0
            THEN 'passenger_count_negative' END,
            'error',
            'passenger_count',
            trip.passenger_count::text,
            'Passenger count tidak boleh negatif.'
        ),
        (
            CASE WHEN trip.passenger_count > 8
            THEN 'passenger_count_outlier' END,
            'warning',
            'passenger_count',
            trip.passenger_count::text,
            'Passenger count di atas delapan dianggap tidak wajar.'
        ),
        (
            CASE WHEN
                extract(epoch FROM (
                    trip.tpep_dropoff_datetime - trip.tpep_pickup_datetime
                )) / 60.0 > 360
            THEN 'duration_outlier' END,
            'warning',
            'trip_duration_minutes',
            (
                extract(epoch FROM (
                    trip.tpep_dropoff_datetime - trip.tpep_pickup_datetime
                )) / 60.0
            )::text,
            'Durasi di atas enam jam ditandai sebagai outlier.'
        ),
        (
            CASE WHEN trip.trip_distance > 100
            THEN 'distance_outlier' END,
            'warning',
            'trip_distance',
            trip.trip_distance::text,
            'Jarak di atas 100 mil ditandai sebagai outlier.'
        ),
        (
            CASE WHEN trip.fare_amount > 500
            THEN 'fare_outlier' END,
            'warning',
            'fare_amount',
            trip.fare_amount::text,
            'Fare di atas 500 ditandai sebagai outlier.'
        ),
        (
            CASE WHEN trip.total_amount > 1000
            THEN 'total_amount_outlier' END,
            'warning',
            'total_amount',
            trip.total_amount::text,
            'Total amount di atas 1000 ditandai sebagai outlier.'
        )
    ) AS issue (
        error_type,
        severity,
        offending_column,
        offending_value,
        rule_description
    )
    WHERE issue.error_type IS NOT NULL;

    INSERT INTO silver.taxi_trips_cleaned (
        trip_id,
        source_file,
        source_row_number,
        vendor_id,
        tpep_pickup_datetime,
        tpep_dropoff_datetime,
        passenger_count,
        trip_distance,
        ratecode_id,
        store_and_fwd_flag,
        store_and_fwd_flag_label,
        pu_location_id,
        do_location_id,
        payment_type,
        payment_type_label,
        fare_amount,
        extra,
        mta_tax,
        tip_amount,
        tolls_amount,
        improvement_surcharge,
        total_amount,
        congestion_surcharge,
        airport_fee,
        cbd_congestion_fee,
        trip_duration_minutes,
        pickup_date,
        pickup_hour,
        pickup_day_name,
        is_weekend,
        time_period
    )
    SELECT
        md5(trip.source_file || ':' || trip.source_row_number::text)::uuid,
        trip.source_file,
        trip.source_row_number,
        trip.vendor_id,
        trip.tpep_pickup_datetime,
        trip.tpep_dropoff_datetime,
        trip.passenger_count,
        trip.trip_distance,
        trip.ratecode_id,
        trip.store_and_fwd_flag,
        CASE trip.store_and_fwd_flag
            WHEN 'Y' THEN 'Store and Forward'
            WHEN 'N' THEN 'Normal'
            ELSE 'Unknown'
        END,
        trip.pu_location_id,
        trip.do_location_id,
        trip.payment_type,
        CASE trip.payment_type
            WHEN 1 THEN 'Credit Card'
            WHEN 2 THEN 'Cash'
            WHEN 3 THEN 'No Charge'
            WHEN 4 THEN 'Dispute'
            WHEN 6 THEN 'Voided Trip'
            ELSE 'Unknown'
        END,
        trip.fare_amount,
        trip.extra,
        trip.mta_tax,
        trip.tip_amount,
        trip.tolls_amount,
        trip.improvement_surcharge,
        trip.total_amount,
        trip.congestion_surcharge,
        trip.airport_fee,
        trip.cbd_congestion_fee,
        extract(epoch FROM (
            trip.tpep_dropoff_datetime - trip.tpep_pickup_datetime
        )) / 60.0,
        trip.tpep_pickup_datetime::date,
        extract(hour FROM trip.tpep_pickup_datetime)::smallint,
        trim(to_char(trip.tpep_pickup_datetime, 'Day')),
        extract(isodow FROM trip.tpep_pickup_datetime) IN (6, 7),
        CASE
            WHEN extract(hour FROM trip.tpep_pickup_datetime) BETWEEN 0 AND 5
                THEN 'Late Night'
            WHEN extract(hour FROM trip.tpep_pickup_datetime) BETWEEN 6 AND 10
                THEN 'Morning'
            WHEN extract(hour FROM trip.tpep_pickup_datetime) BETWEEN 11 AND 15
                THEN 'Afternoon'
            WHEN extract(hour FROM trip.tpep_pickup_datetime) BETWEEN 16 AND 19
                THEN 'Evening Rush'
            ELSE 'Night'
        END
    FROM bronze.raw_taxi_trips AS trip
    WHERE NOT EXISTS (
        SELECT 1
        FROM silver.data_quality_issues AS issue
        WHERE issue.source_file = trip.source_file
          AND issue.source_row_number = trip.source_row_number
          AND issue.severity = 'error'
    );

    ANALYZE silver.taxi_zones;
    ANALYZE silver.taxi_trips_cleaned;
    ANALYZE silver.data_quality_issues;
END;
$$;

CREATE OR REPLACE FUNCTION gold.refresh_marts()
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    TRUNCATE TABLE
        gold.daily_trip_summary,
        gold.zone_performance_summary,
        gold.payment_behavior_summary,
        gold.route_performance_summary;

    INSERT INTO gold.daily_trip_summary (
        pickup_date,
        total_trips,
        total_revenue,
        average_revenue,
        average_fare,
        average_tip,
        average_distance,
        average_duration
    )
    SELECT
        pickup_date,
        count(*) AS total_trips,
        round(sum(total_amount)::numeric, 2),
        round(avg(total_amount)::numeric, 4),
        round(avg(fare_amount)::numeric, 4),
        round(avg(COALESCE(tip_amount, 0))::numeric, 4),
        round(avg(trip_distance)::numeric, 4),
        round(avg(trip_duration_minutes)::numeric, 4)
    FROM silver.taxi_trips_cleaned
    GROUP BY pickup_date;

    INSERT INTO gold.zone_performance_summary (
        location_id,
        borough,
        zone,
        total_pickup_trips,
        total_dropoff_trips,
        total_revenue,
        average_fare,
        average_tip
    )
    WITH pickup AS (
        SELECT
            pu_location_id AS location_id,
            count(*) AS total_pickup_trips,
            sum(total_amount) AS total_revenue,
            avg(fare_amount) AS average_fare,
            avg(COALESCE(tip_amount, 0)) AS average_tip
        FROM silver.taxi_trips_cleaned
        GROUP BY pu_location_id
    ),
    dropoff AS (
        SELECT
            do_location_id AS location_id,
            count(*) AS total_dropoff_trips
        FROM silver.taxi_trips_cleaned
        GROUP BY do_location_id
    )
    SELECT
        zone.location_id,
        zone.borough,
        zone.zone,
        COALESCE(pickup.total_pickup_trips, 0),
        COALESCE(dropoff.total_dropoff_trips, 0),
        round(COALESCE(pickup.total_revenue, 0)::numeric, 2),
        round(COALESCE(pickup.average_fare, 0)::numeric, 4),
        round(COALESCE(pickup.average_tip, 0)::numeric, 4)
    FROM silver.taxi_zones AS zone
    LEFT JOIN pickup USING (location_id)
    LEFT JOIN dropoff USING (location_id);

    INSERT INTO gold.payment_behavior_summary (
        payment_type_label,
        total_trips,
        total_revenue,
        average_fare,
        average_tip
    )
    SELECT
        payment_type_label,
        count(*),
        round(sum(total_amount)::numeric, 2),
        round(avg(fare_amount)::numeric, 4),
        round(avg(COALESCE(tip_amount, 0))::numeric, 4)
    FROM silver.taxi_trips_cleaned
    GROUP BY payment_type_label;

    INSERT INTO gold.route_performance_summary (
        pu_location_id,
        do_location_id,
        pickup_borough,
        pickup_zone,
        dropoff_borough,
        dropoff_zone,
        total_trips,
        total_revenue,
        average_duration
    )
    SELECT
        trip.pu_location_id,
        trip.do_location_id,
        pickup.borough,
        pickup.zone,
        dropoff.borough,
        dropoff.zone,
        count(*),
        round(sum(trip.total_amount)::numeric, 2),
        round(avg(trip.trip_duration_minutes)::numeric, 4)
    FROM silver.taxi_trips_cleaned AS trip
    JOIN silver.taxi_zones AS pickup
      ON pickup.location_id = trip.pu_location_id
    JOIN silver.taxi_zones AS dropoff
      ON dropoff.location_id = trip.do_location_id
    GROUP BY
        trip.pu_location_id,
        trip.do_location_id,
        pickup.borough,
        pickup.zone,
        dropoff.borough,
        dropoff.zone;

    ANALYZE gold.daily_trip_summary;
    ANALYZE gold.zone_performance_summary;
    ANALYZE gold.payment_behavior_summary;
    ANALYZE gold.route_performance_summary;
END;
$$;
