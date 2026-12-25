-- Purpose: Create an order-status summary based on orders represented in fact_sales.
CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_marts.v_order_status` AS
SELECT
  order_status,
  COUNT(DISTINCT order_id) AS total_orders
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`
GROUP BY order_status;
