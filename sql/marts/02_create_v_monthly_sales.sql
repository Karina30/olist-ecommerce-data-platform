-- Purpose: Create a reusable monthly sales reporting view.
CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_marts.v_monthly_sales` AS
SELECT
  DATE_TRUNC(DATE(order_purchase_timestamp), MONTH) AS sales_month,
  COUNT(DISTINCT order_id) AS total_orders,
  COUNT(*) AS total_order_items,
  ROUND(SUM(item_total_value), 2) AS total_sales,
  ROUND(AVG(item_total_value), 2) AS avg_item_value
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`
GROUP BY sales_month;
