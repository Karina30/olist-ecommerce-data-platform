-- Purpose: Validate the prepared order-level dataset.
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT order_id) AS distinct_order_ids,
  COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_order_ids,
  COUNTIF(item_count IS NULL) AS missing_item_counts,
  COUNTIF(order_total_value IS NULL) AS missing_order_totals
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders_prepared`;

SELECT
  order_status,
  COUNT(*) AS orders_without_items
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders_prepared`
WHERE item_count IS NULL
GROUP BY order_status
ORDER BY orders_without_items DESC;
