-- Purpose: List tables across the RAW, STAGING, and GOLD datasets.
-- Run after the datasets have been created.
SELECT
  table_schema AS dataset_name,
  table_name,
  table_type
FROM `YOUR_GCP_PROJECT_ID.region-asia-south1.INFORMATION_SCHEMA.TABLES`
WHERE table_schema IN ('olist_raw', 'olist_staging', 'olist_gold')
ORDER BY dataset_name, table_name;
