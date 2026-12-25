-- Purpose: Standardize order timestamps and preserve all source orders.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_orders` AS
SELECT
  order_id,
  customer_id,
  order_status,
  SAFE_CAST(order_purchase_timestamp AS TIMESTAMP) AS order_purchase_timestamp,
  SAFE_CAST(order_approved_at AS TIMESTAMP) AS order_approved_at,
  SAFE_CAST(order_delivered_carrier_date AS TIMESTAMP) AS order_delivered_carrier_date,
  SAFE_CAST(order_delivered_customer_date AS TIMESTAMP) AS order_delivered_customer_date,
  SAFE_CAST(order_estimated_delivery_date AS TIMESTAMP) AS order_estimated_delivery_date
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders`;
