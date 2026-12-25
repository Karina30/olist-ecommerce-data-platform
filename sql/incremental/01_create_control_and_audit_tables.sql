-- Development-only metadata tables. Inspect existing schemas before running.
CREATE TABLE IF NOT EXISTS `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.etl_control` (
  pipeline_name STRING,
  source_table STRING,
  last_successful_watermark TIMESTAMP,
  last_run_timestamp TIMESTAMP,
  run_status STRING
);

CREATE TABLE IF NOT EXISTS `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.etl_audit` (
  pipeline_name STRING,
  source_table STRING,
  run_id STRING,
  start_timestamp TIMESTAMP,
  end_timestamp TIMESTAMP,
  records_processed INT64,
  records_inserted INT64,
  records_updated INT64,
  execution_status STRING,
  error_message STRING
);
