# Data Architecture

## Implemented end-to-end architecture

```mermaid
flowchart TD
    A[Olist public CSV files] --> B[Python / Pandas profiling and preparation]
    B --> C[Google Cloud Storage<br/>raw and processed objects]
    C --> D[BigQuery RAW]
    D --> E[BigQuery STAGING]
    E --> F[BigQuery GOLD<br/>dimensions and fact_sales]
    F --> G[BigQuery MARTS<br/>reporting views]
    G --> H[Looker Studio]
```

## Orchestration architecture

The project also includes a BigQuery Pipelines workflow named `olist_ecommerce_data_pipeline`. It uses a separate development dataset, `olist_pipeline_dev`, and contains 40 tasks for RAW checks, STAGING creation and validation, GOLD modelling, MARTS view creation and final validation.

```mermaid
flowchart TD
    A[Tasks 01-10<br/>RAW checks and initial staging] --> B[Tasks 11-20<br/>STAGING build and validation]
    B --> C[Tasks 21-31<br/>GOLD dimensions, fact and checks]
    C --> D[Tasks 32-40<br/>Six MARTS views and final gate]
```

This is a stage-level explanatory diagram, not an export or screenshot of the live DAG. Exact task dependencies should be inspected in the BigQuery Pipelines interface.

## Dataset separation

| Dataset | Role |
|---|---|
| `olist_raw` | Source-aligned BigQuery ingestion |
| `olist_staging` | Standardized staging tables |
| `olist_gold` | Curated dimensions and fact |
| `olist_marts` | Existing reporting views |
| `olist_pipeline_dev` | Isolated development pipeline outputs and quality results |

The original SQL script collection and the 40-task development pipeline are related but distinct implementation artifacts. The SQL scripts in `sql/` target the original dataset layers; pipeline tasks target the development dataset.

## Architecture principles

- Preserve raw source data.
- Separate source ingestion, transformation, dimensional modelling and reporting.
- Keep development pipeline outputs isolated from existing datasets.
- Validate row counts, keys, relationships and measures at layer boundaries.
- Keep reporting metrics at their correct business grain.

## Implemented advanced components and remaining operational work

Snapshot-based incremental reconciliation, control/audit metadata, monitoring queries and a partitioning/clustering experiment are documented. The incremental approach is not CDC, and performance gains are not claimed without measured comparisons. Recurring scheduling and formal IAM review remain approval-dependent.
