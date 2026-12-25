-- Purpose: Create the customer dimension at one row per customer_id.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.dim_customer` AS
SELECT
  customer_id,
  customer_unique_id,
  customer_zip_code_prefix,
  customer_city,
  customer_state
FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_customers`;
