-- Purpose: Create the sales fact at one row per order item.
-- Source grain: (order_id, order_item_id).
-- Note: order_total_value is intentionally not included because it repeats at
-- order level and must not be summed across order-item rows.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.fact_sales` AS
SELECT
  i.order_id,
  i.order_item_id,
  o.customer_id,
  i.product_id,
  i.seller_id,
  CAST(FORMAT_DATE('%Y%m%d', DATE(o.order_purchase_timestamp)) AS INT64) AS date_key,
  o.order_status,
  o.order_purchase_timestamp,
  o.order_delivered_customer_date,
  o.delivery_days,
  i.shipping_limit_date,
  i.price,
  i.freight_value,
  i.item_total_value
FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_order_items` i
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_staging.stg_orders_prepared` o
  ON i.order_id = o.order_id;
