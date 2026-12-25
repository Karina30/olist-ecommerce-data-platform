SELECT 'orders_incremental' AS table_name, COUNT(*) AS row_count
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental`
UNION ALL
SELECT 'orders_incremental_optimized', COUNT(*)
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_optimized`;
