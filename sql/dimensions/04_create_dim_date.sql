-- Purpose: Create a calendar dimension covering the observed order purchase dates.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.dim_date` AS
WITH date_bounds AS (
  SELECT
    MIN(DATE(order_purchase_timestamp)) AS min_date,
    MAX(DATE(order_purchase_timestamp)) AS max_date
  FROM `YOUR_GCP_PROJECT_ID.olist_staging.stg_orders`
  WHERE order_purchase_timestamp IS NOT NULL
),
calendar AS (
  SELECT calendar_date
  FROM date_bounds,
  UNNEST(GENERATE_DATE_ARRAY(min_date, max_date)) AS calendar_date
)
SELECT
  CAST(FORMAT_DATE('%Y%m%d', calendar_date) AS INT64) AS date_key,
  calendar_date AS full_date,
  EXTRACT(YEAR FROM calendar_date) AS year,
  EXTRACT(QUARTER FROM calendar_date) AS quarter,
  EXTRACT(MONTH FROM calendar_date) AS month,
  FORMAT_DATE('%B', calendar_date) AS month_name,
  EXTRACT(DAY FROM calendar_date) AS day,
  EXTRACT(DAYOFWEEK FROM calendar_date) AS day_of_week,
  FORMAT_DATE('%A', calendar_date) AS day_name,
  EXTRACT(ISOWEEK FROM calendar_date) AS iso_week
FROM calendar;
