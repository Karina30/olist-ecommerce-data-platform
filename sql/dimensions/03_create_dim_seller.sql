-- Purpose: Create the seller dimension at one row per seller_id.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.dim_seller` AS
SELECT
  seller_id,
  seller_zip_code_prefix,
  seller_city,
  seller_state
FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_sellers`;
