# Data Lineage

## End-to-end lineage

```mermaid
flowchart TD
    A[Olist source CSV files] --> B[Python profiling and preparation]
    B --> C[Google Cloud Storage raw / processed]
    C --> D[BigQuery RAW]
    D --> E[BigQuery STAGING]
    E --> F[BigQuery GOLD]
    F --> G[BigQuery MARTS]
    G --> H[Looker Studio]
```

## Layer responsibilities

| Layer | Input | Output / responsibility |
|---|---|---|
| Local profiling | Olist CSV files | Profiling observations and `orders_prepared.csv` |
| GCS | Original and prepared CSV files | Cloud object storage |
| RAW | GCS objects | Source-aligned BigQuery tables |
| STAGING | RAW tables | Standardized and prepared tables |
| GOLD | STAGING tables | Dimensions and item-grain sales fact |
| MARTS | GOLD model | Business-facing reporting views |
| Reporting | MARTS views | Looker Studio dashboard |

## Development pipeline lineage

The 40-task BigQuery pipeline implements a separate development flow in `olist_pipeline_dev`. It validates source tables, creates development STAGING objects, builds GOLD dimensions and fact data, creates six MARTS views and runs final quality checks.

## Grain and join cautions

- Orders: one row per `order_id`.
- Order items: one row per `(order_id, order_item_id)`.
- Payments: one payment record per source row.
- Reviews: one review record per source row; review identity is composite in the observed source.
- `fact_sales`: one row per order item.
- Reduce to one row per order before calculating order-level delivery metrics.
