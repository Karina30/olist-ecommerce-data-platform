# Project Handover and Operating Guide

## Project identity

Olist E-Commerce Data Engineering Platform — a batch analytics platform built with Python, Google Cloud Storage, BigQuery, BigQuery Pipelines and Looker Studio.

## Main cloud environment

- Project ID used in the implementation: `YOUR_GCP_PROJECT_ID`.
- Region: `asia-south1`.
- Main datasets: `olist_raw`, `olist_staging`, `olist_gold`, `olist_marts`.
- Isolated development dataset: `olist_pipeline_dev`.
- Pipeline: `olist_ecommerce_data_pipeline` (40 tasks).

Before sharing or reusing this project, review whether the project identifier and screenshots are allowed by the relevant account/employer policy.

## Run sequence

1. Obtain the public Olist dataset from its official source.
2. Place CSV files locally under `data/raw/` (not in public Git).
3. Run the profiling notebook and inspect `data/processed/orders_prepared.csv`.
4. Upload approved files to GCS and load RAW tables in BigQuery.
5. Run staging, dimensional, fact and marts SQL only after checking target datasets.
6. Run and inspect the 40-task BigQuery development pipeline in its GCP environment.
7. Validate incremental proof-of-concept objects separately from the core DAG.
8. Inspect monitoring and job history; record actual metrics.
9. Validate the Looker Studio dashboard.

## Important boundaries

- The 40-task BigQuery Pipeline is not automatically recreated by uploading the SQL folder.
- GitHub Actions is a Python test workflow only; it does not deploy BigQuery.
- Incremental orders processing is a snapshot/hash demonstration, not CDC.
- Scheduling and IAM changes require approval from the resource owner.
- Never commit credentials or customer-level source data to a public repository.

## Recovery

Use `docs/27_pipeline_monitoring_and_recovery.md` and `docs/21_operations_runbook.md`. Preserve the last successful state, diagnose the failing task/query, repair the cause, rerun safely, and verify final row counts and audit metadata.

## ZIP review and publication readiness

The supplied ZIP was checked for obvious credential patterns in text files, broken local Markdown links, Python test failures and notebook syntax errors. This is not a guarantee that every possible secret or restricted detail has been identified. Review the actual Git changes and repository history before publishing.

This ZIP contains no raw/processed CSV data and no GCP or Looker screenshots. Python unit tests pass locally; verify the GitHub Actions run after replacing the repository contents.
