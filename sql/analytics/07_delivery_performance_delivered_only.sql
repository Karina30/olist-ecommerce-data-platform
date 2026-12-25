-- Purpose: Delivered-order KPI only, excluding non-delivered statuses.
-- Deduplicate to one record per order because fact_sales is item-grain.
WITH order_level AS (
  SELECT DISTINCT order_id, delivery_days
  FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`
  WHERE order_status = 'delivered'
)
SELECT
  COUNT(*) AS total_delivered_orders,
  ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
  MIN(delivery_days) AS min_delivery_days,
  MAX(delivery_days) AS max_delivery_days
FROM order_level
WHERE delivery_days IS NOT NULL;
