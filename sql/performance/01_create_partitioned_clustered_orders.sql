-- Experimental copy only. Confirm timestamp type and source schema before running.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_optimized`
PARTITION BY DATE(SAFE_CAST(order_purchase_timestamp AS TIMESTAMP))
CLUSTER BY customer_id
AS
SELECT *
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental`;
