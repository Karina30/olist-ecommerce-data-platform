-- Purpose: Validate fact grain, key completeness, and sales measures.
SELECT
  COUNT(*) AS fact_rows,
  COUNT(DISTINCT CONCAT(order_id, '-', CAST(order_item_id AS STRING))) AS distinct_order_items,
  COUNTIF(order_id IS NULL) AS missing_order_ids,
  COUNTIF(order_item_id IS NULL) AS missing_order_item_ids,
  COUNTIF(product_id IS NULL) AS missing_product_ids,
  COUNTIF(seller_id IS NULL) AS missing_seller_ids,
  COUNTIF(item_total_value IS NULL) AS missing_item_totals,
  COUNTIF(item_total_value < 0) AS negative_item_totals
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`;
