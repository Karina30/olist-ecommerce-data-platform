-- Purpose: Standardize payment fields while preserving payment-record grain.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_payments` AS
SELECT
  CAST(order_id AS STRING) AS order_id,
  SAFE_CAST(payment_sequential AS INT64) AS payment_sequential,
  payment_type,
  SAFE_CAST(payment_installments AS INT64) AS payment_installments,
  SAFE_CAST(payment_value AS NUMERIC) AS payment_value
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_payments`;
