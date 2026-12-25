-- Purpose: Inventory all four project datasets using regional metadata.
SELECT
  table_schema AS dataset_name,
  table_name,
  table_type
FROM `YOUR_GCP_PROJECT_ID.region-asia-south1.INFORMATION_SCHEMA.TABLES`
WHERE table_schema IN (
  'olist_raw',
  'olist_staging',
  'olist_gold',
  'olist_marts'
)
ORDER BY dataset_name, table_name;
