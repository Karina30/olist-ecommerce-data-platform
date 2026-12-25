# SQL Script Catalog

The SQL library contains reusable examples for the original BigQuery RAW/STAGING/GOLD/MARTS implementation, validation and analysis, plus development-only incremental, monitoring and performance scripts.

## Folder guide

| Folder | Purpose |
|---|---|
| `validation/` | RAW, staging, GOLD, pipeline and incremental quality checks |
| `staging/` | Standardized STAGING tables |
| `dimensions/` | Dimensional tables |
| `facts/` | Item-grain sales fact and validation |
| `gold/` | GOLD dataset and publication helpers |
| `analytics/` | Read-only business analysis |
| `marts/` | Reporting views |
| `incremental/` | Snapshot/hash MERGE proof of concept and control/audit scripts |
| `monitoring/` | Audit/control views and BigQuery job history queries |
| `performance/` | Partitioning, clustering and benchmark experiments |

## Important boundaries

- The 40-task BigQuery Pipeline DAG was created in the BigQuery Pipelines interface. The SQL folder is not a complete export of that DAG.
- Incremental processing is a snapshot/hash demonstration, not source CDC.
- The scripts target project `YOUR_GCP_PROJECT_ID` and region `asia-south1`; change identifiers only after verifying the intended environment.
- Review every `CREATE OR REPLACE` target before execution. Use the isolated development dataset for experiments.
- Do not replace existing original datasets or dashboard resources without explicit authorization.
- Capture real job metrics; do not invent benchmark numbers.

## Recommended execution order

1. Read-only inventory and validation queries.
2. STAGING scripts.
3. Dimensions and fact scripts.
4. GOLD publication helper, if appropriate for the environment.
5. Analytics and MARTS scripts.
6. Incremental setup scripts in `incremental/` (development only).
7. Monitoring queries in `monitoring/`.
8. Performance experiments in `performance/` (development only).
