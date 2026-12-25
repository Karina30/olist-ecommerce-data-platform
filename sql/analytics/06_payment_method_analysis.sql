-- Purpose: Analyze payment method usage and value from payment-grain records.
SELECT
  payment_type,
  COUNT(*) AS payment_records,
  COUNT(DISTINCT order_id) AS distinct_orders,
  ROUND(SUM(payment_value), 2) AS total_payment_value,
  ROUND(AVG(payment_value), 2) AS avg_payment_value
FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_payments`
GROUP BY payment_type
ORDER BY total_payment_value DESC;
