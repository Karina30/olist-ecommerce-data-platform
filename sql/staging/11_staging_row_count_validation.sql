-- Purpose: Compare raw and staging row counts after staging table creation.
SELECT 'customers' AS table_name,
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.customers`) AS raw_rows,
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_customers`) AS staging_rows
UNION ALL SELECT 'orders',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.orders`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_orders`)
UNION ALL SELECT 'order_items',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_items`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_order_items`)
UNION ALL SELECT 'products',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.products`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_products`)
UNION ALL SELECT 'sellers',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.sellers`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_sellers`)
UNION ALL SELECT 'payments',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_payments`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_payments`)
UNION ALL SELECT 'reviews',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_reviews`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_reviews`)
UNION ALL SELECT 'geolocation',
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_raw.geolocation`),
       (SELECT COUNT(*) FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_geolocation`);
