-- Purpose: Create a product-category performance reporting view.
CREATE OR REPLACE VIEW `YOUR_GCP_PROJECT_ID.olist_marts.v_category_sales` AS
SELECT
  COALESCE(p.product_category_name_english, p.product_category_name, 'unknown') AS product_category,
  COUNT(DISTINCT f.order_id) AS total_orders,
  COUNT(*) AS total_items,
  ROUND(SUM(f.item_total_value), 2) AS total_sales
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales` f
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_gold.dim_product` p
  ON f.product_id = p.product_id
GROUP BY product_category;
