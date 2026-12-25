# BigQuery Setup, Ingestion, and Transformations

## Project configuration

- GCP project ID: `YOUR_GCP_PROJECT_ID`
- Region: `asia-south1`

## Datasets

| Dataset | Purpose |
|---|---|
| `olist_raw` | Raw source tables |
| `olist_staging` | Standardized staging tables |
| `olist_gold` | Dimensional model |
| `olist_marts` | Existing reporting views |
| `olist_pipeline_dev` | Isolated outputs from the 40-task development pipeline |

The existing RAW, STAGING, GOLD and MARTS datasets are preserved. The development pipeline uses `olist_pipeline_dev` so its transformations and validation objects remain separate.

## RAW ingestion

Ten tables were loaded from Cloud Storage: nine original Olist CSV datasets and `orders_prepared`, generated locally from source orders and order items.

| Table | Expected rows |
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

## Category translation load exception

The raw `category_translation` table was loaded without skipping the header row. Its columns are `string_field_0` and `string_field_1`. The staging query aliases these fields to `product_category_name` and `product_category_name_english`. The raw table was not overwritten.

## Existing STAGING layer

Dataset: `olist_staging`.

Tables:
- `stg_orders`
- `stg_customers`
- `stg_products`
- `stg_sellers`
- `stg_order_items`
- `stg_payments`
- `stg_reviews`
- `stg_category_translation`
- `stg_orders_prepared`
- `stg_geolocation`

Transformations include timestamp and numeric standardization, corrected product length column names, item-level total calculation, and category translation aliases.

## Existing GOLD layer

Dataset: `olist_gold`.

Tables:
- `dim_customer`
- `dim_product`
- `dim_seller`
- `dim_date`
- `fact_sales`

The fact grain is one row per `(order_id, order_item_id)`. Expected row count for `fact_sales` is 112,650.

## Existing MARTS layer

Dataset: `olist_marts`.

The SQL scripts in this repository define five named reporting views:
- `v_monthly_sales`
- `v_category_sales`
- `v_seller_performance`
- `v_order_status`
- `v_delivery_performance`

The Looker Studio dashboard is a completed project component. The live dashboard's connected data sources and the six views validated in the development pipeline should be documented separately; do not assume the original `olist_marts` dataset contains the development-only `v_overview_kpis` view.

## Development pipeline

Pipeline: `olist_ecommerce_data_pipeline`  
Development dataset: `olist_pipeline_dev`  
Task count: 40

The development pipeline creates and validates staging tables, GOLD dimensions and `fact_sales`, and six analytical views:
- `v_overview_kpis`
- `v_monthly_sales`
- `v_category_sales`
- `v_seller_performance`
- `v_order_status`
- `v_delivery_performance`

The project execution history records successful pipeline tasks and expected final validation outputs. See `16_gcp_pipeline_implementation.md`.

## Permissions and metadata

The regional `INFORMATION_SCHEMA` inventory query ran successfully after BigQuery Metadata Viewer and BigQuery Job User access were granted. Do not change IAM permissions without the project administrator's approval.

## Reproducibility and execution safety

SQL scripts are stored under `sql/`. They are reference scripts for the original dataset layers, not a source export of all 40 pipeline task definitions. Inspect live table schemas before rebuilding tables or views. Confirm the active project and target dataset before running any `CREATE OR REPLACE` statement.
