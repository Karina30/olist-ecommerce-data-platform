-- Inspect the final gate and MARTS quality summary produced by the dev pipeline.
SELECT *
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.dq_dev_pipeline_final_gate`;

SELECT *
FROM `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.dq_dev_marts_summary`;
