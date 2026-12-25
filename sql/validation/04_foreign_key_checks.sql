-- Purpose: Identify orphaned records before joining source tables.
SELECT 'orders_to_customers' AS relationship, COUNT(*) AS unmatched_rows
FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders` o
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_raw.customers` c USING (customer_id)
WHERE c.customer_id IS NULL
UNION ALL
SELECT 'items_to_orders', COUNT(*)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_items` i
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_raw.orders` o USING (order_id)
WHERE o.order_id IS NULL
UNION ALL
SELECT 'items_to_products', COUNT(*)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_items` i
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_raw.products` p USING (product_id)
WHERE p.product_id IS NULL
UNION ALL
SELECT 'items_to_sellers', COUNT(*)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_items` i
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_raw.sellers` s USING (seller_id)
WHERE s.seller_id IS NULL
UNION ALL
SELECT 'payments_to_orders', COUNT(*)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_payments` p
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_raw.orders` o USING (order_id)
WHERE o.order_id IS NULL
UNION ALL
SELECT 'reviews_to_orders', COUNT(*)
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_reviews` r
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_raw.orders` o USING (order_id)
WHERE o.order_id IS NULL;
