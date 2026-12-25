# Pipeline Monitoring and Recovery

## Monitoring

Development monitoring objects include `v_incremental_execution_monitor` and `v_etl_control_monitor`. Reusable queries are available in `sql/monitoring/`. The project implementation notes record these monitoring views and related query checks as created and validated.

Monitor:
- Pipeline task execution status.
- Incremental execution history.
- Records inserted and updated.
- Execution duration.
- Query bytes processed.
- ETL control status.

## Failure Investigation

1. Identify the failed pipeline task or query.
2. Review its execution details.
3. Check source and target availability.
4. Review SQL errors and IAM permissions.
5. Validate row counts and business keys.
6. Correct the underlying issue.
7. Rerun the appropriate operation.
8. Verify the audit record and final data.

## Recovery Considerations

- Preserve the last successful processing state.
- Avoid advancing the watermark after a failed run.
- Ensure MERGE operations are safe to rerun.
- Investigate duplicate and missing records.
- Record the resolution in the execution history.

## Scheduling and permissions

Recurring scheduling and formal IAM changes require approval from the GCP resource owner. Do not enable schedules or change office-account IAM roles as part of this portfolio packaging exercise.

## Operational Ownership

Document the authorized pipeline owner, execution frequency, access requirements and escalation procedure.
