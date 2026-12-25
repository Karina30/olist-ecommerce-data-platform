-- Build a development source snapshot and hash all source columns.
-- Raw order timestamps may be STRING in the ingested RAW table; preserve source types.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_source` AS
SELECT
  o.*,
  TO_HEX(SHA256(TO_JSON_STRING(o))) AS row_hash
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders` AS o;
