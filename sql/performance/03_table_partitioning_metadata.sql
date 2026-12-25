SELECT
  table_name,
  ddl
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.INFORMATION_SCHEMA.TABLES`
WHERE table_name IN ('orders_incremental', 'orders_incremental_optimized');
