SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT order_id) AS distinct_order_ids,
  COUNTIF(order_id IS NULL) AS null_order_ids,
  COUNTIF(row_hash IS NULL) AS null_row_hashes
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental`;
