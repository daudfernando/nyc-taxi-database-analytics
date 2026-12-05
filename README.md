# NYC Taxi Database Analytics

**End-to-end PostgreSQL analytics pipeline | Data quality, dimensional modelling, and advanced SQL**

An automated analytics pipeline for January 2026 NYC Yellow Taxi trip records. The project transforms raw transportation data into validated, reusable analytical datasets for investigating demand, revenue, payment behaviour, geographic performance, and operational anomalies.

Built by Daud Fernando as a Data Engineering capstone.

## Business problem

Transportation analysts need consistent, reliable trip-level data to understand where demand is concentrated, how revenue varies across routes and time periods, and which records require quality investigation.

Raw trip records can contain missing values, invalid timestamps, inconsistent monetary amounts, and unusual journey characteristics. This pipeline separates ingestion, validation, transformation, and reporting so that analytical results are reproducible and traceable to source records.

## Recorded results

The following metrics come from the repository's recorded PostgreSQL execution, pipeline run **4**, generated on **5 July 2026 (UTC)**.

| Metric | Recorded result |
| --- | ---: |
| Valid trips | 3,518,147 |
| Total recorded trip revenue | USD 104,393,973.66 |
| Average revenue per valid trip | USD 29.6730 |
| Weekday share of valid trips | 71.26% |
| Credit card trips | 2,193,005 |
| Successfully executed analytical queries | 23 / 23 |
| Highest-revenue pickup zone | JFK Airport |
| Revenue attributed to JFK Airport pickup trips | USD 11,225,004.77 |

Revenue refers to the aggregation defined by the project's SQL models, not audited operator profit or net income. These figures describe the validated dataset under the project's quality rules, not necessarily all NYC taxi activity.

Execution evidence: [results summary](query_results/summary.md), [query manifest](query_results/manifest.csv), [CSV results](query_results/csv/), and [individual analytical reports](query_results/markdown/). The recorded run includes query timestamps, durations, output row counts, and execution statuses.

## Architecture

```mermaid
flowchart TD
    S[NYC TLC trip Parquet and taxi zone CSV] --> B[PostgreSQL Bronze: raw trips and zones]
    B --> V[SQL validation and transformation]
    V --> C[Silver: cleaned trips]
    V --> Q[Silver: data quality issues]
    C --> G[Gold: analytical marts and views]
    G --> A[23 analytical SQL queries]
    A --> O[CSV and Markdown outputs]
    B -. load metrics .-> U[Audit schema]
    V -. quality metrics .-> U
    A -. execution metrics .-> U
```

The audit schema records pipeline status, row counts, execution durations, and load operations. See the [entity relationship diagram](docs/erd.md) for the database model.

## Technology stack

| Layer | Technology |
| --- | --- |
| Source data | NYC TLC Parquet and taxi-zone CSV |
| Database and transformations | PostgreSQL, SQL |
| Ingestion and orchestration | Python, Bash, PostgreSQL COPY |
| Local infrastructure | Docker Compose |
| Analytics delivery | SQL, CSV, Markdown |
| Operational controls | Audit tables, runtime logs, unit tests |

## Data quality

Validation distinguishes errors that exclude records from the cleaned dataset from warnings that preserve records for analysis and audit.

| Severity | Rules |
| --- | --- |
| Error | Missing or incorrectly ordered pickup/drop-off timestamps; missing, zero, or negative distance; missing or negative fare/total amounts; pickup outside January 2026; unknown pickup/drop-off locations; negative passenger count. |
| Warning | Missing, zero, or greater-than-eight passenger count; duration above six hours; distance above 100 miles; fare above USD 500; total amount above USD 1,000. |

These thresholds are explicit analytical assumptions. Warnings are retained in Silver and recorded for audit. Negative monetary amounts are treated as errors in this implementation; a separate refund fact model could support a different business interpretation.

The recorded run identifies missing passenger count as the most frequent quality issue, with 1,088,058 occurrences. Issue counts are rule occurrences and should not be interpreted as unique rejected trips.

## Reliability and idempotency

- Bronze identifies source records using the primary key `(source_file, source_row_number)`.
- The loader skips a source when the existing row count matches its Parquet metadata. A partially loaded source is deleted and reloaded within a transaction.
- Silver and Gold are refreshed transactionally through `silver.refresh_silver(run_id)` and `gold.refresh_marts()`.
- Repeated execution is designed to avoid duplicate trips and mart outputs.
- Each execution creates a separate audit run, preserving operational history.
- `logs/pipeline.log` is recreated per execution; historical run status remains in `audit.pipeline_run`.

## Analytical models

- `gold.vw_trip_enriched`
- `gold.vw_daily_trip_summary`
- `gold.vw_zone_performance`
- `gold.vw_payment_behavior`
- `gold.vw_route_performance`

Physical marts are refreshed after Silver to reduce repeated large aggregations for rankings, trends, and window analyses.

## Analytical use cases

The 23 SQL queries cover:

- Demand and revenue trends, peak hours, and weekday/weekend comparisons.
- Payment behaviour, pickup-zone performance, and route frequency.
- Data quality monitoring and unusual daily trip patterns.
- Geographic revenue rankings and destination coverage.
- Common table expressions, subqueries, advanced joins, and window functions.
- Running totals, seven-day moving averages, and day-over-day revenue using `LAG`.

Each generated Markdown report records its SQL source, timestamp, run ID, output row count, result table, and corresponding insights.

## Repository structure

```text
data/raw/                Source Parquet and CSV (not committed)
db/init/                 Seven SQL bootstrap files: schemas, tables, constraints,
                         views, and functions
queries/                 23 analytical SQL queries
query_results/csv/        Recorded CSV results
query_results/markdown/   Per-query results and insights
query_results/manifest.csv  Execution status, timings, and output metadata
query_results/summary.md    Summary of recorded results
scripts/                 Python orchestration and Bash entry point
docs/                    ERD and analytical documentation
logs/                    Runtime logs
```

## Getting started

Prerequisites:

- Docker Desktop with Docker Compose v2.
- WSL when using the Bash entry point on Windows.
- Sufficient disk space for PostgreSQL and the raw Parquet dataset.

Local Python is not required for the Docker-based loader. Run the following commands from the repository root.

All configuration uses environment variables. To customise local defaults:

```bash
cp .env.example .env
```

Default credentials are for local development only. Do not commit the `.env` file.

### Run the complete pipeline

Using WSL or a compatible Bash environment:

```bash
chmod +x scripts/run_database_pipeline.sh
bash scripts/run_database_pipeline.sh
```

Alternatively, use Docker Compose:

```bash
docker compose up -d db
docker compose build pipeline
docker compose run --rm pipeline
```

The pipeline obtains the raw data, creates schemas and tables, loads Bronze in batches using PostgreSQL COPY, validates and transforms Silver, refreshes Gold, executes all 23 queries, and writes result files, audit records, and logs.

### Run a single query

```bash
docker compose exec -T db psql \
  -U taxi_user \
  -d nyc_taxi_analytics \
  -f /dev/stdin < queries/q01_total_valid_trips.sql
```

To open an interactive PostgreSQL session:

```bash
docker compose exec db psql -U taxi_user -d nyc_taxi_analytics
```

### Inspect execution logs

```bash
tail -f logs/pipeline.log
```

Logs include source URL, path and file size, Parquet metadata, batch size, idempotency decisions, stage durations, SQL bootstrap files, layer row counts, issue counts by severity, query results, and final pipeline status.

## Testing and verification

Source inventory validation:

```bash
python -m unittest discover -s tests -v
```

Local Python is needed for this optional host-side test command.

Runtime configuration and service inspection:

```bash
docker compose config
docker compose ps
```

Verification criteria for a successful complete run:

- All 23 queries have status `success` in the execution manifest.
- All 23 CSV and Markdown output files are generated.
- Bronze row counts match the corresponding source metadata.
- Repeated execution skips complete Bronze sources without duplicating records.

The repository contains results from a recorded execution. A fresh run should be validated independently before reporting new performance or correctness metrics.

## Reset local database

The following command deletes persistent local Docker database volumes for the project:

```bash
docker compose down -v
```

Use only when a database reset is intended. Host-side raw files in `data/raw/` are not removed.

## Scope and limitations

- The project covers NYC Yellow Taxi records for January 2026.
- Initial loads and refreshes require disk space and execution time because the dataset contains millions of records.
- Data-quality thresholds reflect project-specific modelling choices and should be reviewed for other use cases.
- Missing passenger counts are retained as warnings; negative amounts are excluded under the current rules.
- Large raw files are not included in the repository and can be downloaded again from NYC TLC.
- Recorded query durations are environment-specific measurements, not production service-level guarantees.

## Data source

[NYC Taxi and Limousine Commission — Trip Record Data](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)

---

**Author:** [Daud Fernando](https://github.com/daudfernando)  
Independent data engineering and analytics project using public transportation data.
