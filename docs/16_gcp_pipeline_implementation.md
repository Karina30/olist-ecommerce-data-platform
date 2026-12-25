# BigQuery Pipeline Implementation

## Overview

**Pipeline:** `olist_ecommerce_data_pipeline`  
**GCP project:** `YOUR_GCP_PROJECT_ID`  
**Development dataset:** `olist_pipeline_dev`  
**Orchestration:** BigQuery Pipelines

The pipeline provides a development workflow for validating source data, building staging objects, creating a dimensional GOLD model, publishing analytical MARTS views and checking final outputs.

## Task groups

| Task range | Stage | Main responsibility |
|---|---|---|
| 01–10 | RAW and initial staging | RAW table checks, source quality gate and initial development staging validation |
| 11–20 | STAGING | Create and validate development staging tables |
| 21–31 | GOLD | Validate staging, create dimensions and fact, validate relationships and measures |
| 32–40 | MARTS and final gate | Create six views, validate view inventory/data, execute final quality gate |

This is a stage-level summary. Use the live pipeline DAG and task details as the authoritative source for exact task names and dependency edges.

## Key known final tasks

- `38_validate_dev_marts_inventory`: checks the expected six development views.
- `39_validate_dev_marts_data`: creates `dq_dev_marts_summary` with row counts for the six views.
- `40_validate_dev_pipeline_final_gate`: creates `dq_dev_pipeline_final_gate` and checks key GOLD row counts plus six populated MARTS views.

## Development GOLD objects

- `dim_customer` — expected 99,441 rows.
- `dim_product` — expected 32,951 rows.
- `dim_seller` — expected 3,095 rows.
- `dim_date` — calendar dimension derived from order purchase dates.
- `fact_sales` — expected 112,650 rows, one row per order item.

## Development MARTS views

- `v_overview_kpis`
- `v_monthly_sales`
- `v_category_sales`
- `v_seller_performance`
- `v_order_status`
- `v_delivery_performance`

## Validation strategy

The pipeline includes checks for:
- RAW source availability and quality.
- STAGING row counts and data quality.
- GOLD table row counts.
- Fact-to-dimension relationships.
- Sales measures and invalid values.
- Category coverage.
- MARTS view inventory.
- MARTS view data availability.
- Final pipeline gate.

## Execution result

The project owner reported that all 40 pipeline tasks passed and that validation queries returned expected results, including the expected six-view output.

For a formal execution record, capture the following from the live BigQuery Pipelines execution details:
- Execution/run ID.
- Start and completion timestamps.
- Total duration.
- Final status.
- Any retries or warnings.

Do not invent these operational values.

## Dataset isolation and safety

The development pipeline writes to `olist_pipeline_dev`. The original datasets `olist_raw`, `olist_staging`, `olist_gold` and `olist_marts`, and the existing Looker Studio dashboard, were kept separate from this development workflow according to the project implementation notes.

## Evidence

This ZIP does not include live GCP execution screenshots or an exported BigQuery Pipelines DAG. Mermaid diagrams in `docs/06_architecture.md` show only the high-level stage flow. Add live screenshots only after capturing them from the authorized account and checking employer sharing rules.

## Related work and remaining items

- A separate snapshot-based incremental orders proof of concept is documented in `docs/25_incremental_orders_implementation.md`; it is not CDC and is separate from this 40-task DAG.
- Incremental control/audit monitoring and BigQuery job-history queries are documented under `sql/monitoring/`.
- A partitioned/clustered experimental copy and benchmark queries are documented under `sql/performance/`; record actual metrics before claiming improvement.
- Recurring scheduling and formal IAM review remain approval-dependent.
- GitHub Actions runs Python unit tests only; it does not deploy or execute this BigQuery DAG.
