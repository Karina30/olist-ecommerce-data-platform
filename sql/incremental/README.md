# Incremental Orders SQL

These scripts document the development-only snapshot-based incremental proof of concept in `olist_pipeline_dev`. Review schemas and run order before execution. They are not a live CDC pipeline and do not replace the 40-task BigQuery Pipelines DAG.

Recommended order: `01_create_control_and_audit_tables.sql`, `02_create_incremental_source.sql`, `03_create_incremental_target.sql`, `04_merge_orders_incremental.sql`, then validation/monitoring scripts. The initial target is loaded from the source snapshot. Do not rerun setup scripts blindly against an existing target.
