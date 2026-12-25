-- Purpose: Create the curated GOLD dataset in the same BigQuery region.
CREATE SCHEMA IF NOT EXISTS `YOUR_GCP_PROJECT_ID.olist_gold`
OPTIONS(location = 'asia-south1');
