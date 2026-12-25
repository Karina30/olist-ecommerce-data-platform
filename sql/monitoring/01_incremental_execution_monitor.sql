CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.v_incremental_execution_monitor` AS
SELECT
  pipeline_name,
  source_table,
  run_id,
  start_timestamp,
  end_timestamp,
  TIMESTAMP_DIFF(end_timestamp, start_timestamp, SECOND) AS duration_seconds,
  records_processed,
  records_inserted,
  records_updated,
  execution_status,
  error_message
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.etl_audit`;

SELECT *
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.v_incremental_execution_monitor`
ORDER BY start_timestamp DESC;
