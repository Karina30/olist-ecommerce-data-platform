CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.v_etl_control_monitor` AS
SELECT
  pipeline_name,
  source_table,
  last_successful_watermark,
  last_run_timestamp,
  run_status
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.etl_control`;

SELECT *
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.v_etl_control_monitor`;
