-- Purpose: Create a seller-level sales performance view.
CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_marts.v_seller_performance` AS
SELECT
  f.seller_id,
  s.seller_city,
  s.seller_state,
  COUNT(DISTINCT f.order_id) AS total_orders,
  COUNT(*) AS total_items_sold,
  ROUND(SUM(f.item_total_value), 2) AS total_sales
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales` f
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_gold.dim_seller` s
  ON f.seller_id = s.seller_id
GROUP BY f.seller_id, s.seller_city, s.seller_state;
