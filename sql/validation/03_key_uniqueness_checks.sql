-- Purpose: Check expected primary keys and the order-item composite key.
SELECT 'customers.customer_id' AS key_name, COUNT(*) AS row_count,
       COUNT(DISTINCT customer_id) AS distinct_key_count
FROM `YOUR_GCP_PROJECT_ID.olist_raw.customers`
UNION ALL
SELECT 'orders.order_id', COUNT(*), COUNT(DISTINCT order_id)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders`
UNION ALL
SELECT 'products.product_id', COUNT(*), COUNT(DISTINCT product_id)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.products`
UNION ALL
SELECT 'sellers.seller_id', COUNT(*), COUNT(DISTINCT seller_id)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.sellers`;

-- Order items must be unique by (order_id, order_item_id).
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT CONCAT(order_id, '-', CAST(order_item_id AS STRING))) AS distinct_composite_keys,
  COUNT(*) - COUNT(DISTINCT CONCAT(order_id, '-', CAST(order_item_id AS STRING))) AS duplicate_composite_keys
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_items`;
