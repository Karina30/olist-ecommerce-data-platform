-- Run each SELECT separately and compare bytes processed and duration in Job details.
-- Original table
SELECT order_status, COUNT(*) AS order_count
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental`
WHERE SAFE_CAST(order_purchase_timestamp AS TIMESTAMP) >= TIMESTAMP('2017-01-01')
  AND SAFE_CAST(order_purchase_timestamp AS TIMESTAMP) < TIMESTAMP('2017-07-01')
GROUP BY order_status
ORDER BY order_status;

-- Partitioned and clustered experimental copy
SELECT order_status, COUNT(*) AS order_count
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_optimized`
WHERE SAFE_CAST(order_purchase_timestamp AS TIMESTAMP) >= TIMESTAMP('2017-01-01')
  AND SAFE_CAST(order_purchase_timestamp AS TIMESTAMP) < TIMESTAMP('2017-07-01')
GROUP BY order_status
ORDER BY order_status;
