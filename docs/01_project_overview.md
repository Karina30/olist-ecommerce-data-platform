# Project Overview

## Objective

Build a portfolio-grade data platform using the Olist Brazilian E-Commerce Public Dataset. The project demonstrates data profiling, preparation, cloud storage, BigQuery ingestion, SQL transformations, dimensional modelling, data quality validation, pipeline orchestration and reporting.

## Business questions

- How do sales and order-item volumes trend by month?
- Which product categories and sellers contribute the most sales?
- What is the distribution of order statuses?
- How long do delivered orders take?
- Which payment methods are used?

## Implemented components

- Local source profiling and prepared orders using Python/Pandas.
- GCS raw and processed storage workflow.
- BigQuery RAW and STAGING datasets.
- GOLD dimensions and order-item fact table.
- MARTS reporting views.
- Looker Studio sales and operations dashboard.
- 40-task BigQuery development pipeline using `olist_pipeline_dev`.
- SQL validation across RAW, STAGING, GOLD and development MARTS objects.
- Snapshot-based incremental orders proof of concept, control/audit metadata and monitoring queries.
- Python validation helpers and GitHub Actions unit-test workflow.

## Current scope boundaries

The core batch workflow and 40-task development pipeline are reported as complete based on the project's execution history. The incremental demonstration uses snapshot/hash reconciliation and is not CDC. Partitioning/clustering is documented as an experiment without an asserted performance gain. Recurring scheduling and formal IAM review remain approval-dependent. GitHub Actions validates Python only and does not deploy GCP resources.
