-- One-time initial target load. Do not rerun over an existing incremental target
-- unless intentionally resetting the development proof of concept.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental` AS
SELECT *
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_source`;
