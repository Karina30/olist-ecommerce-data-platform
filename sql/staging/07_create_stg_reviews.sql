-- Purpose: Standardize review fields and timestamps.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_reviews` AS
SELECT
  CAST(review_id AS STRING) AS review_id,
  CAST(order_id AS STRING) AS order_id,
  SAFE_CAST(review_score AS INT64) AS review_score,
  review_comment_title,
  review_comment_message,
  SAFE_CAST(review_creation_date AS TIMESTAMP) AS review_creation_date,
  SAFE_CAST(review_answer_timestamp AS TIMESTAMP) AS review_answer_timestamp
FROM `YOUR_GCP_PROJECT_ID.olist_raw.order_reviews`;
