# Q05 — Payment type apa yang paling sering digunakan?

- SQL: `queries/q05_payment_type_usage.sql`
- Executed at: `2026-07-05T23:25:26.469933+00:00`
- Pipeline run ID: `4`
- Result rows: `5`

## Hasil

| payment_type_label | total_trips | total_revenue | average_fare | average_tip |
| --- | --- | --- | --- | --- |
| Credit Card | 2193005 | 64608900.48 | 19.4185 | 4.1125 |
| Unknown | 995301 | 31362828.12 | 25.1681 | 0.3787 |
| Cash | 292972 | 7364899.96 | 19.4764 | 0.0004 |
| Dispute | 27724 | 824217.02 | 23.5447 | 0.0020 |
| No Charge | 9145 | 233128.08 | 19.7676 | 0.0002 |

## Insight

Query menghasilkan 5 baris. Baris teratas berdasarkan urutan SQL menunjukkan payment_type_label=Credit Card, total_trips=2193005, total_revenue=64608900.48, average_fare=19.4185.
