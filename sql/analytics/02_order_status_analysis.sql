-- Purpose: Count orders by status from the prepared order-level table.
SELECT
  order_status,
  COUNT(*) AS total_orders
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`
GROUP BY order_status
ORDER BY total_orders DESC;
