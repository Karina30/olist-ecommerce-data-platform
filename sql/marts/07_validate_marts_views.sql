-- Purpose: Verify reporting views were created and return expected outputs.
SELECT table_name, table_type
FROM `YOUR_GCP_PROJECT_ID.olist_marts.INFORMATION_SCHEMA.TABLES`
ORDER BY table_name;

SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_marts.v_monthly_sales`
ORDER BY sales_month;

SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_marts.v_category_sales`
ORDER BY total_sales DESC
LIMIT 10;

SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_marts.v_seller_performance`
ORDER BY total_sales DESC
LIMIT 10;

SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_marts.v_order_status`
ORDER BY total_orders DESC;

SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_marts.v_delivery_performance`
ORDER BY avg_delivery_days DESC;
