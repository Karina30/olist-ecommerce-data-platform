-- Purpose: Analyze monthly sales using item-level sales values.
-- SUM(item_total_value) is safe at the order-item grain.
SELECT
  DATE_TRUNC(DATE(order_purchase_timestamp), MONTH) AS sales_month,
  COUNT(DISTINCT order_id) AS total_orders,
  COUNT(*) AS total_order_items,
  ROUND(SUM(item_total_value), 2) AS total_sales,
  ROUND(AVG(item_total_value), 2) AS avg_item_value
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`
GROUP BY sales_month
ORDER BY sales_month;
