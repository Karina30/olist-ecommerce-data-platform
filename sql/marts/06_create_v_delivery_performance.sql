-- Purpose: Create delivery KPIs at order grain.
-- Important: fact_sales is one row per order item. DISTINCT prevents an order
-- with multiple items from receiving extra weight in the delivery average.
CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_marts.v_delivery_performance` AS
WITH order_level AS (
  SELECT DISTINCT order_id, order_status, delivery_days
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
GROUP BY order_status;
