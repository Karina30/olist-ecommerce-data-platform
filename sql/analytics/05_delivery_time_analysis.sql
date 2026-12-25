-- Purpose: Calculate delivery KPIs once per order, not once per order item.
-- fact_sales has one row per order item, so deduplicate order-level attributes
-- before averaging delivery_days to avoid weighting multi-item orders more heavily.
WITH order_level AS (
  SELECT DISTINCT
    order_id,
    order_status,
    delivery_days
  FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`
)
SELECT
  order_status,
  COUNT(*) AS total_orders,
  ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
  MIN(delivery_days) AS min_delivery_days,
  MAX(delivery_days) AS max_delivery_days
FROM order_level
WHERE delivery_days IS NOT NULL
GROUP BY order_status
ORDER BY avg_delivery_days DESC;
