-- Purpose: Preserve the prepared order-level dataset and standardize its types.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_orders_prepared` AS
SELECT
  CAST(order_id AS STRING) AS order_id,
  CAST(customer_id AS STRING) AS customer_id,
  order_status,
  SAFE_CAST(order_purchase_timestamp AS TIMESTAMP) AS order_purchase_timestamp,
  SAFE_CAST(order_approved_at AS TIMESTAMP) AS order_approved_at,
  SAFE_CAST(order_delivered_carrier_date AS TIMESTAMP) AS order_delivered_carrier_date,
  SAFE_CAST(order_delivered_customer_date AS TIMESTAMP) AS order_delivered_customer_date,
  SAFE_CAST(order_estimated_delivery_date AS TIMESTAMP) AS order_estimated_delivery_date,
  SAFE_CAST(delivery_days AS FLOAT64) AS delivery_days,
  SAFE_CAST(item_count AS INT64) AS item_count,
  SAFE_CAST(order_total_value AS NUMERIC) AS order_total_value
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders_prepared`;
