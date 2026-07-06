# Entity Relationship Diagram

```mermaid
erDiagram
    AUDIT_PIPELINE_RUN ||--o{ AUDIT_LOAD_AUDIT : records
    AUDIT_PIPELINE_RUN ||--o{ SILVER_DATA_QUALITY_ISSUES : detects

    BRONZE_RAW_TAXI_ZONES {
        int location_id PK
        text borough
        text zone
        text service_zone
        text source_file
    }

    BRONZE_RAW_TAXI_TRIPS {
        text source_file PK
        bigint source_row_number PK
        timestamp tpep_pickup_datetime
        timestamp tpep_dropoff_datetime
        float trip_distance
        int pu_location_id
        int do_location_id
        float total_amount
    }

    SILVER_TAXI_ZONES {
        int location_id PK
        text borough
        text zone
        text service_zone
    }

    SILVER_TAXI_TRIPS_CLEANED {
        uuid trip_id PK
        text source_file UK
        bigint source_row_number UK
        timestamp tpep_pickup_datetime
        timestamp tpep_dropoff_datetime
        int pu_location_id FK
        int do_location_id FK
        float trip_duration_minutes
        date pickup_date
        text time_period
        float total_amount
    }

    SILVER_DATA_QUALITY_ISSUES {
        uuid trip_id
        text source_file PK
        bigint source_row_number PK
        text error_type PK
        text severity
        bigint pipeline_run_id FK
    }

    GOLD_DAILY_TRIP_SUMMARY {
        date pickup_date PK
        bigint total_trips
        numeric total_revenue
    }

    GOLD_ZONE_PERFORMANCE_SUMMARY {
        int location_id PK
        text borough
        text zone
        bigint total_pickup_trips
        numeric total_revenue
    }

    GOLD_PAYMENT_BEHAVIOR_SUMMARY {
        text payment_type_label PK
        bigint total_trips
        numeric total_revenue
    }

    GOLD_ROUTE_PERFORMANCE_SUMMARY {
        int pu_location_id PK
        int do_location_id PK
        bigint total_trips
        numeric total_revenue
    }

    BRONZE_RAW_TAXI_ZONES ||--|| SILVER_TAXI_ZONES : standardized_to
    BRONZE_RAW_TAXI_TRIPS ||--o| SILVER_TAXI_TRIPS_CLEANED : cleaned_to
    BRONZE_RAW_TAXI_TRIPS ||--o{ SILVER_DATA_QUALITY_ISSUES : evaluated_as
    SILVER_TAXI_ZONES ||--o{ SILVER_TAXI_TRIPS_CLEANED : pickup_location
    SILVER_TAXI_ZONES ||--o{ SILVER_TAXI_TRIPS_CLEANED : dropoff_location
    SILVER_TAXI_TRIPS_CLEANED ||--o{ GOLD_DAILY_TRIP_SUMMARY : aggregates
    SILVER_TAXI_TRIPS_CLEANED ||--o{ GOLD_ZONE_PERFORMANCE_SUMMARY : aggregates
    SILVER_TAXI_TRIPS_CLEANED ||--o{ GOLD_PAYMENT_BEHAVIOR_SUMMARY : aggregates
    SILVER_TAXI_TRIPS_CLEANED ||--o{ GOLD_ROUTE_PERFORMANCE_SUMMARY : aggregates
```

Catatan: relasi Bronze ke Silver merupakan lineage transformasi. Foreign key
fisik diterapkan pada trip Silver ke zone Silver dan tabel audit.
