# NYC Taxi Database Analytics

Capstone Project 2 ini melanjutkan pipeline NYC Yellow Taxi Januari 2026 dari
Capstone Project 1 ke PostgreSQL. Raw Parquet dan taxi-zone CSV dimuat ke Bronze,
dibersihkan dengan SQL ke Silver, diringkas ke Gold, lalu digunakan untuk
menjawab 23 business questions. Hasil query aktual disimpan terpisah dari source
SQL.

## Arsitektur

```text
NYC TLC Parquet/CSV
        |
        v
bronze.raw_taxi_trips + bronze.raw_taxi_zones
        |
        | SQL data-quality rules dan transformasi
        v
silver.taxi_trips_cleaned + silver.data_quality_issues
        |
        | SQL aggregation, join, dan reusable views
        v
gold marts/views
        |
        | 23 SQL business questions
        v
query_results/csv + query_results/markdown
```

Schema `audit` mencatat status pipeline, row count, durasi, dan setiap proses
load. ERD lengkap tersedia di [docs/erd.md](docs/erd.md).

## Struktur penting

- `data/raw/`: raw Parquet dan zone CSV; tidak di-commit.
- `db/init/`: tujuh SQL untuk schema, table, constraint, view, dan function.
- `queries/`: 23 source SQL business question.
- `query_results/csv/`: output CSV aktual.
- `query_results/markdown/`: tabel dan insight per query.
- `query_results/manifest.csv`: status eksekusi seluruh query.
- `query_results/summary.md`: ringkasan hasil nyata.
- `scripts/`: Python OOP orchestration dan Bash entrypoint.
- `docs/`: ERD dan insight report.
- `logs/`: runtime log.

## Prasyarat

- Docker Desktop dengan Docker Compose v2.
- WSL jika menjalankan Bash entrypoint dari Windows.
- Ruang disk yang cukup untuk PostgreSQL dan raw Parquet.

Python lokal tidak wajib karena loader berjalan di container.

## Konfigurasi

Semua konfigurasi menggunakan environment variable. Salin `.env.example`
menjadi `.env` bila ingin mengganti default:

```bash
cp .env.example .env
```

Credential default hanya untuk development lokal. Jangan commit `.env`.

## Menjalankan end-to-end

Dari WSL:

```bash
cd "/mnt/c/Purwadhika/Modul 2/capstone/nyc_taxi_database_analytics"
chmod +x scripts/run_database_pipeline.sh
bash scripts/run_database_pipeline.sh
```

Alternatif Docker Compose:

```bash
docker compose up -d db
docker compose build pipeline
docker compose run --rm pipeline
```

Pipeline akan:

1. Memastikan raw file tersedia.
2. Membuat schema dan tabel.
3. Load raw data ke Bronze memakai batch dan PostgreSQL `COPY`.
4. Menjalankan data-quality rules serta transformasi SQL ke Silver.
5. Membangun Gold marts/views.
6. Menjalankan 23 query.
7. Menyimpan CSV, Markdown, manifest, summary, audit, dan log.

## Menjalankan query

Seluruh query otomatis dijalankan oleh pipeline. Untuk satu query secara manual:

```bash
docker compose exec db psql \
  -U taxi_user \
  -d nyc_taxi_analytics \
  -f /dev/stdin < queries/q01_total_valid_trips.sql
```

Untuk membuka PostgreSQL:

```bash
docker compose exec db psql -U taxi_user -d nyc_taxi_analytics
```

## Idempotency

Bronze menggunakan primary key `(source_file, source_row_number)`. Loader
melewati source yang jumlah barisnya sudah cocok dengan metadata Parquet. Jika
load sebelumnya parsial, semua row source tersebut dihapus dalam transaksi lalu
dimuat ulang.

Silver dan Gold dibangun ulang secara transactional melalui
`silver.refresh_silver(run_id)` dan `gold.refresh_marts()`. Menjalankan pipeline
berulang tidak menggandakan trip atau hasil mart. Setiap eksekusi tetap memiliki
audit run baru agar histori operasional tidak hilang.

## Logging

Setiap eksekusi membuat ulang `logs/pipeline.log` dari keadaan kosong sehingga
traceback atau pesan dari run lama tidak tercampur dengan status run terbaru.
Histori status run tetap tersedia secara terpisah di `audit.pipeline_run`.

Log terbaru menampilkan:

- URL, path, dan ukuran raw file
- metadata Parquet, batch size, serta idempotent load decision
- waktu mulai, selesai, dan durasi setiap tahap
- setiap file SQL bootstrap
- row count Bronze, Silver, Gold, dan seluruh mart
- breakdown setiap data-quality rule berdasarkan severity
- nama, pertanyaan, durasi, row count, file output, dan hasil teratas 23 query
- jumlah CSV/Markdown, manifest, serta status akhir pipeline

Pantau log dari WSL:

```bash
tail -f logs/pipeline.log
```

## Data-quality rules

Severity `error` membuat record tidak masuk `silver.taxi_trips_cleaned`:

- datetime null atau pickup tidak sebelum dropoff
- jarak null, nol, atau negatif
- fare/total amount null atau negatif
- pickup di luar Januari 2026
- pickup/dropoff location tidak ditemukan
- passenger count negatif

Severity `warning` tetap masuk Silver dan dicatat untuk audit:

- passenger count null, nol, atau di atas delapan
- durasi di atas enam jam
- jarak di atas 100 mil
- fare di atas 500
- total amount di atas 1.000

Asumsi ini mencegah nilai yang melanggar constraint masuk Silver tanpa
menyembunyikan record mencurigakan.

## Gold marts dan views

- `gold.vw_trip_enriched`
- `gold.vw_daily_trip_summary`
- `gold.vw_zone_performance`
- `gold.vw_payment_behavior`
- `gold.vw_route_performance`

Physical mart direfresh setelah Silver selesai agar ranking, tren, dan window
analysis tidak berulang kali menghitung agregasi besar.

## Business questions

Folder `queries/` mencakup seluruh 23 pertanyaan: valid trip, revenue, peak
demand, weekday/weekend, payment, zone dan route, time period, data quality,
anomaly, CTE/subquery/advanced join, ranking, running total, moving average,
`LAG`, dan top zone per borough.

Setiap result Markdown mencantumkan SQL source, timestamp, pipeline run ID, row
count, tabel aktual, dan insight yang dibuat dari result set yang sama.

## Reset database

Perintah berikut menghapus seluruh persistent database lokal project:

```bash
docker compose down -v
```

Jalankan hanya jika memang ingin memulai dari database kosong. Raw file host
di `data/raw/` tidak ikut terhapus.

## Pengujian

Validasi inventory source:

```bash
python -m unittest discover -s tests -v
```

Validasi runtime utama:

```bash
docker compose config
docker compose ps
```

Keberhasilan akhir dibuktikan oleh:

- `query_results/manifest.csv` berisi 23 status `success`
- 23 CSV dan 23 Markdown tersedia
- row count Bronze sama dengan metadata source
- pipeline kedua melewati load Bronze tanpa duplikasi

## Kendala dan asumsi

- Dataset memiliki jutaan row, sehingga load dan refresh pertama membutuhkan
  waktu dan disk lebih besar daripada Capstone 1.
- Passenger count dapat null pada source; diperlakukan sebagai warning agar
  tidak menghilangkan volume besar tanpa dasar bisnis.
- Negative monetary values diperlakukan sebagai error untuk memenuhi constraint
  non-negatif. Jika perusahaan menganggapnya refund, model dapat dikembangkan
  dengan fact refund terpisah.
- Raw file besar tidak di-upload ke GitHub. Pipeline dapat mengunduh ulang dari
  URL NYC TLC.
