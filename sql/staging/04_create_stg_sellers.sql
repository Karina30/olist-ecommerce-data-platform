-- Purpose: Standardize seller identifiers and location attributes.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_sellers` AS
SELECT
  CAST(seller_id AS STRING) AS seller_id,
  SAFE_CAST(seller_zip_code_prefix AS INT64) AS seller_zip_code_prefix,
  seller_city,
  seller_state
FROM `YOUR_GCP_PROJECT_ID.olist_raw.sellers`;
