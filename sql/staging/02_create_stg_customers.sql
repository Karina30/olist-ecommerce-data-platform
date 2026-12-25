-- Purpose: Standardize customer identifiers and location attributes.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_customers` AS
SELECT
  CAST(customer_id AS STRING) AS customer_id,
  CAST(customer_unique_id AS STRING) AS customer_unique_id,
  SAFE_CAST(customer_zip_code_prefix AS INT64) AS customer_zip_code_prefix,
  customer_city,
  customer_state
FROM `YOUR_GCP_PROJECT_ID.olist_raw.customers`;
