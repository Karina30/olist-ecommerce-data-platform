-- Purpose: Run core quality checks on the published GOLD layer.
SELECT 'dim_customer' AS table_name, COUNT(*) AS total_rows,
       COUNT(DISTINCT customer_id) AS distinct_key_values
FROM `YOUR_GCP_PROJECT_ID.olist_gold.dim_customer`
UNION ALL
SELECT 'dim_product', COUNT(*), COUNT(DISTINCT product_id)
FROM `YOUR_GCP_PROJECT_ID.olist_gold.dim_product`
UNION ALL
SELECT 'dim_seller', COUNT(*), COUNT(DISTINCT seller_id)
FROM `YOUR_GCP_PROJECT_ID.olist_gold.dim_seller`;

SELECT
  COUNT(*) AS fact_rows,
  COUNT(DISTINCT CONCAT(order_id, '-', CAST(order_item_id AS STRING))) AS unique_order_items,
  COUNTIF(order_id IS NULL) AS missing_order_ids,
  COUNTIF(product_id IS NULL) AS missing_product_ids,
  COUNTIF(seller_id IS NULL) AS missing_seller_ids,
  COUNTIF(item_total_value IS NULL) AS missing_item_totals
FROM `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales`;
