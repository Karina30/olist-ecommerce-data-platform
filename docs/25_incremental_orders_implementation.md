# Incremental Orders Implementation Record

## Scope

Development-only snapshot-based incremental processing for `olist_raw.orders`, using the isolated dataset `olist_pipeline_dev`.

## Objects

- `orders_incremental_source`
- `orders_incremental`
- `etl_control`
- `etl_audit`
- `v_incremental_execution_monitor`
- `v_etl_control_monitor`

## Processing

A SHA-256 hash is generated from the serialized source row. `order_id` is the merge key. New records are inserted; changed rows are updated only when their hash differs. A successful run is recorded in control and audit metadata.

## Test record

The recorded test outcomes include an initial 99,441-row load, an unchanged idempotent rerun, and a controlled one-row update test using temporary test copies. Temporary test tables were dropped after the test.

## Limitation

`order_purchase_timestamp` is not a last-modified timestamp. This approach demonstrates hash-based snapshot reconciliation, not reliable CDC. Production use requires a source change feed or a defined periodic full-snapshot reconciliation and late-arrival strategy.
