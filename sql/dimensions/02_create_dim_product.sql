-- Purpose: Create the product dimension and attach English category names.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.dim_product` AS
SELECT
  p.product_id,
  p.product_category_name,
  t.product_category_name_english,
  p.product_name_length,
  p.product_description_length,
  p.product_photos_qty,
  p.product_weight_g,
  p.product_length_cm,
  p.product_height_cm,
  p.product_width_cm
FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_products` p
LEFT JOIN `YOUR_GCP_PROJECT_ID.olist_staging.stg_category_translation` t
  ON p.product_category_name = t.product_category_name;
