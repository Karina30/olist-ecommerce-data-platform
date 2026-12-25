-- Purpose: Publish validated dimensional and fact tables from STAGING to GOLD.
CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_gold.dim_customer` AS
SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_staging.dim_customer`;

CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_gold.dim_product` AS
SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_staging.dim_product`;

CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_gold.dim_seller` AS
SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_staging.dim_seller`;

CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_gold.dim_date` AS
SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_staging.dim_date`;

CREATE OR REPLACE TABLE `YOUR_GCP_PROJECT_ID.olist_gold.fact_sales` AS
SELECT * FROM `YOUR_GCP_PROJECT_ID.olist_staging.fact_sales`;
