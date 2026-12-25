-- Purpose: Quantify duplicates and ZIP-prefix ambiguity without deleting data.
SELECT
  COUNT(*) AS total_rows,
  COUNTIF(is_duplicate) AS exact_duplicate_rows,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(is_duplicate), COUNT(*)), 2) AS exact_duplicate_pct,
  COUNT(DISTINCT geolocation_zip_code_prefix) AS distinct_zip_prefixes
FROM (
  SELECT
    *,
    ROW_NUMBER() OVER (
      PARTITION BY geolocation_zip_code_prefix, geolocation_lat,
                   geolocation_lng, geolocation_city, geolocation_state
    ) > 1 AS is_duplicate
  FROM `YOUR_GCP_PROJECT_ID.olist_raw.geolocation`
);

SELECT
  COUNTIF(distinct_coordinate_pairs > 1) AS zip_prefixes_with_multiple_coordinate_pairs
FROM (
  SELECT
    geolocation_zip_code_prefix,
    COUNT(DISTINCT TO_JSON_STRING(STRUCT(geolocation_lat, geolocation_lng))) AS distinct_coordinate_pairs
  FROM `YOUR_GCP_PROJECT_ID.olist_raw.geolocation`
  GROUP BY geolocation_zip_code_prefix
);
