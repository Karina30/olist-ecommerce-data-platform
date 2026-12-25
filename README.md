# Olist E-Commerce Data Engineering Platform

An end-to-end batch data engineering portfolio project built with the Olist Brazilian E-Commerce Public Dataset. It demonstrates local data profiling, cloud object storage, BigQuery ingestion and transformations, dimensional modelling, data quality validation, pipeline orchestration, incremental snapshot reconciliation, monitoring and business reporting.

> **Implementation status:** The 40-task BigQuery development pipeline was reported as successfully executed, with its validation queries returning the expected results. Its development objects are isolated in `olist_pipeline_dev`. The repository documents the SQL implementation and supporting evidence without claiming that GitHub Actions deploys or runs GCP resources.

## Business problem

Transform multiple e-commerce operational datasets into a structured analytics platform that can answer questions such as:
- How do sales and order-item volumes change over time?
- Which product categories and sellers contribute the most sales?
- What is the distribution of order statuses?
- How does delivery performance vary?
- Which payment methods are used?

## Architecture

```mermaid
flowchart TD
    A[Olist public CSV datasets] --> B[Python and Pandas profiling / preparation]
    B --> C[Google Cloud Storage<br/>raw and processed objects]
    C --> D[BigQuery RAW]
    D --> E[BigQuery STAGING]
    E --> F[BigQuery GOLD<br/>dimensions and fact_sales]
    F --> G[BigQuery MARTS<br/>analytical views]
    G --> H[Looker Studio]
    I[BigQuery Pipelines<br/>40-task development DAG] --> J[olist_pipeline_dev]
    D -. source validation .-> I
```

The 40-task BigQuery development pipeline is a separate orchestration implementation that creates and validates development objects in `olist_pipeline_dev`. See [pipeline implementation](docs/16_gcp_pipeline_implementation.md) and [architecture details](docs/06_architecture.md).

## Technology stack

- Python 3.12, Pandas
- Jupyter Notebook / JupyterLab
- Google Cloud Storage
- Google BigQuery and Standard SQL
- BigQuery Pipelines
- Looker Studio
- Git and GitHub Actions

## Data model

```mermaid
flowchart TB
    F[(fact_sales<br/>one row per order item)]
    C[dim_customer] --- F
    P[dim_product] --- F
    S[dim_seller] --- F
    D[dim_date] --- F
```

**Fact grain:** one row per `(order_id, order_item_id)`.

**Measures:** `price`, `freight_value`, and `item_total_value`, where `item_total_value = price + freight_value`.

See [data modelling details](docs/17_data_modeling.md) and the [data dictionary](docs/22_data_dictionary.md).

## Pipeline

The development pipeline `olist_ecommerce_data_pipeline` contains 40 tasks grouped across:
- Tasks 01–10: RAW validation and initial development staging.
- Tasks 11–20: development STAGING creation and validation.
- Tasks 21–31: GOLD dimensions, fact table and quality checks.
- Tasks 32–40: six MARTS views, MARTS validation and final quality gate.

The pipeline execution was reported successful. Exact execution timestamps, run IDs and durations are intentionally not stated because they must be taken from the live execution details.

## Verified data volumes

| Dataset / object | Rows |
|---|---:|
| customers | 99,441 |
| geolocation | 1,000,163 |
| order_items | 112,650 |
| order_payments | 103,886 |
| order_reviews | 99,224 |
| orders | 99,441 |
| orders_prepared | 99,441 |
| products | 32,951 |
| sellers | 3,095 |
| category_translation | 71 |
| `dim_customer` | 99,441 |
| `dim_product` | 32,951 |
| `dim_seller` | 3,095 |
| `fact_sales` | 112,650 |

The development pipeline validates six MARTS views:
`v_overview_kpis`, `v_monthly_sales`, `v_category_sales`, `v_seller_performance`, `v_order_status`, and `v_delivery_performance`.

## Repository structure

```text
.
├── README.md
├── requirements.txt
├── .gitignore
├── data/                 # README placeholders; source CSVs are not included
├── docs/                 # project, architecture, operations and data dictionary
├── notebooks/            # local profiling and preparation
├── sql/                  # 59 SQL scripts by implementation area
├── src/                  # reusable Python validation helpers
├── tests/                # synthetic-data unit tests
└── .github/workflows/    # Python unit-test CI
```

## Local setup

1. Install Python 3.12 or a compatible version.
2. Create and activate a virtual environment.
3. Install dependencies:

   ```bash
   python -m pip install -r requirements.txt
   ```

4. Download the public Olist dataset from the source described in [source data documentation](docs/03_source_data.md).
5. Place the CSV files under `data/raw/` using the expected filenames.
6. Open `notebooks/01_data_profiling.ipynb` and run it from either the project root or the `notebooks/` directory.
7. The notebook writes `data/processed/orders_prepared.csv`.

The source CSVs and generated processed CSV are not bundled in this ZIP and must remain excluded from a public repository. Running the notebook does not create or modify GCP resources.

## BigQuery configuration

The SQL scripts use the placeholder project ID `YOUR_GCP_PROJECT_ID` and region `asia-south1`. Replace the placeholder only with a project you are authorized to use.

Datasets:
- `olist_raw`
- `olist_staging`
- `olist_gold`
- `olist_marts`
- `olist_pipeline_dev` (isolated development pipeline objects)

The archived SQL scripts target the original RAW/STAGING/GOLD/MARTS datasets. The 40-task development pipeline is documented separately; the SQL folder is not a full export of the DAG task definitions.

The raw category translation table uses `string_field_0` and `string_field_1` because its header row was not skipped during ingestion. The staging SQL aliases these fields to the business column names.

## Data engineering decisions

- Preserve raw source data.
- Use `(order_id, order_item_id)` as the order-item grain.
- Keep `fact_sales` at one row per order item.
- Do not sum order-level totals after joining them to item-grain facts.
- Payments and reviews can have multiple records per order.
- ZIP prefix alone is not a unique geolocation key.
- Retain missing item counts and order totals as NULL for the 775 orders without matching item records.
- Calculate order-level delivery averages after reducing item-grain data to one row per order.

## Automated tests and CI

Run the deterministic synthetic-data unit tests from the repository root:

```bash
python -m unittest discover -s tests -v
```

The tests validate required columns, unique/non-null order identifiers, expected row counts, unmatched-order handling and delivered-order metrics. They do not require private Olist CSV files. GitHub Actions runs this same command on pushes and pull requests to `main` and `master`.

**CI scope:** Python tests only. The workflow does not connect to GCP, execute BigQuery SQL, deploy the 40-task pipeline or publish Looker Studio.

## SQL execution safety

The SQL files are reference/reproducibility scripts. Before executing any `CREATE OR REPLACE` statement:
- Confirm the active GCP project and dataset.
- Inspect the target table schema.
- Confirm the query is intended for the target dataset.
- Do not run scripts against production datasets without authorization and a rollback/recovery plan.

## Documentation

Start with:
- [Project overview](docs/01_project_overview.md)
- [Architecture](docs/06_architecture.md)
- [Data quality](docs/05_data_quality.md)
- [BigQuery](docs/09_bigquery.md)
- [Pipeline implementation](docs/16_gcp_pipeline_implementation.md)
- [Data model](docs/17_data_modeling.md)
- [Operations runbook](docs/21_operations_runbook.md)
- [Final validation checklist](docs/29_final_project_validation_checklist.md)

## Incremental processing and operations

A development-only snapshot-based incremental orders proof of concept uses a SHA-256 row hash, `order_id` MERGE key, control metadata and audit logging. `order_purchase_timestamp` is not a reliable last-modified timestamp; this is not CDC. See [incremental implementation](docs/25_incremental_orders_implementation.md), [monitoring](docs/27_pipeline_monitoring_and_recovery.md), and the SQL in `sql/incremental/` and `sql/monitoring/`.

A partitioned and clustered experimental copy is documented separately. Performance gains are not claimed because measured comparison values have not been added to the benchmark record. See [performance benchmark](docs/26_bigquery_performance_benchmark.md).

## Public repository safety

- Do not commit credentials, service-account keys, `.env` files, or office-confidential screenshots.
- Do not publish raw customer-level source data or the prepared CSV.
- Review GCP project identifiers and screenshots against employer/account policy.
- Add genuine GCP execution screenshots only if sharing is permitted.
- `.gitignore` does not remove files already tracked by Git; inspect the staged changes and repository history before publishing.
