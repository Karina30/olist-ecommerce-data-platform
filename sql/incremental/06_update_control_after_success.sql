-- Execute only after the MERGE and validation have succeeded.
-- The purchase timestamp is an observed event-time watermark, not CDC metadata.
MERGE `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.etl_control` AS T
USING (
  SELECT
    'olist_orders_snapshot_incremental' AS pipeline_name,
    'olist_raw.orders' AS source_table,
    MAX(SAFE_CAST(order_purchase_timestamp AS TIMESTAMP)) AS observed_watermark
  FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_source`
) AS S
ON T.pipeline_name = S.pipeline_name AND T.source_table = S.source_table
WHEN MATCHED THEN UPDATE SET
  last_successful_watermark = S.observed_watermark,
  last_run_timestamp = CURRENT_TIMESTAMP(),
  run_status = 'SUCCESS'
WHEN NOT MATCHED THEN INSERT
  (pipeline_name, source_table, last_successful_watermark, last_run_timestamp, run_status)
VALUES
  (S.pipeline_name, S.source_table, S.observed_watermark, CURRENT_TIMESTAMP(), 'SUCCESS');
