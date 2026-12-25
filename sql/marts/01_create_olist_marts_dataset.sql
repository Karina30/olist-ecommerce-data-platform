-- Purpose: Create the reporting dataset in the same BigQuery region.
CREATE SCHEMA IF NOT EXISTS `YOUR_GCP_PROJECT_ID.olist_marts`
OPTIONS(location = 'asia-south1');
