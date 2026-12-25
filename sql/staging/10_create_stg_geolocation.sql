-- Purpose: Standardize geolocation fields; retain duplicates pending a business rule.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_staging.stg_geolocation` AS
SELECT
  SAFE_CAST(geolocation_zip_code_prefix AS INT64) AS geolocation_zip_code_prefix,
  SAFE_CAST(geolocation_lat AS FLOAT64) AS geolocation_lat,
  SAFE_CAST(geolocation_lng AS FLOAT64) AS geolocation_lng,
  geolocation_city,
  geolocation_state
FROM `YOUR_GCP_PROJECT_ID.olist_raw.geolocation`;
