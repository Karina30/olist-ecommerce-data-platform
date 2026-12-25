# Pipeline Operations Runbook

## Scope

This runbook describes operational checks for the development pipeline:

`olist_ecommerce_data_pipeline`

Development dataset: `olist_pipeline_dev`.

## Before execution

1. Confirm the active GCP project is `YOUR_GCP_PROJECT_ID`.
2. Confirm the development dataset is available in `asia-south1`.
3. Review the task graph and dependencies.
4. Confirm the upstream RAW tables are available.
5. Confirm the user has the required approved BigQuery permissions.
6. Review whether another execution is currently running.

## Execution

1. Open BigQuery Studio and Pipelines.
2. Open `olist_ecommerce_data_pipeline`.
3. Review the DAG and task configuration.
4. Start the intended pipeline execution.
5. Monitor task status and execution details.
6. Confirm the final task `40_validate_dev_pipeline_final_gate` succeeds.
7. Inspect the final gate output and six-view validation result.

## Troubleshooting

| Symptom | Investigation |
|---|---|
| Compilation error | Inspect the task SQL and task configuration |
| Missing table | Check upstream task status and dataset/table names |
| Row-count mismatch | Compare source and target counts and transformation filters |
| Duplicate records | Review the actual business key and join cardinality |
| Permission denied | Ask the GCP administrator to review required IAM access |
| Failed quality gate | Inspect the relevant `dq_dev_*` validation table |
| MARTS view has zero rows | Check source data, filters and upstream view dependencies |

## Rerun guidance

Fix the underlying issue first. Confirm whether the task uses `CREATE OR REPLACE` and understand the affected development objects before rerunning. Use the full pipeline only when the dependency chain and source state are ready.

## Operational evidence

For each important execution, record:
- Execution ID.
- Start and end timestamps.
- Duration.
- Final status.
- Failed tasks and error messages, if any.
- Final gate output.

Do not record credentials, tokens, private account details or restricted project information in this repository.
