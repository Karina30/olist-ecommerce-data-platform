-- Purpose: Validate source table row counts in the BigQuery RAW layer.
SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM `YOUR_GCP_PROJECT_ID.olist_raw.customers`
UNION ALL SELECT 'geolocation', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.geolocation`
UNION ALL SELECT 'order_items', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_items`
UNION ALL SELECT 'order_payments', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_payments`
UNION ALL SELECT 'order_reviews', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_reviews`
UNION ALL SELECT 'orders', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders`
UNION ALL SELECT 'orders_prepared', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders_prepared`
UNION ALL SELECT 'products', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.products`
UNION ALL SELECT 'sellers', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.sellers`
UNION ALL SELECT 'category_translation', COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.category_translation`
ORDER BY table_name;
