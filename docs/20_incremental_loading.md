# Incremental Orders Processing

## Implementation status

A development-only, snapshot-based incremental proof of concept was implemented and tested in `olist_pipeline_dev`. It uses the Olist `orders` snapshot, a row hash, a `MERGE` target, control metadata and audit metadata. It is not source CDC and does not prove capture of every late update in a live transactional system.

## Objects

- `orders_incremental_source`: development source snapshot with a computed `row_hash`.
- `orders_incremental`: separate development MERGE target.
- `etl_control`: stores the last observed purchase-timestamp watermark and run status.
- `etl_audit`: stores run identifiers, timestamps, counts, status and error details.

## Processing logic

1. Read the source snapshot and calculate `TO_HEX(SHA256(TO_JSON_STRING(o)))` as `row_hash`.
2. Use `order_id` as the business key.
3. MERGE source rows into the development target.
4. Insert new orders and update existing rows only when the row hash differs.
5. Record processed, inserted and updated counts in the audit table.
6. Update control metadata only after successful validation.

## Validation evidence

- Initial load: 99,441 orders were loaded into the development target.
- Idempotent rerun: expected zero inserts and zero updates when the source snapshot is unchanged.
- Controlled update test: one test copy row was changed, its hash recomputed, and the test MERGE updated exactly one row.
- Temporary test tables were dropped after validation.

These are recorded project test outcomes, not a claim of continuous production ingestion.

## Watermark limitation

`order_purchase_timestamp` is an event/business timestamp, not a reliable last-modified timestamp. It is useful for tracking the maximum observed purchase time but cannot identify all updates to older orders. The current source is a static historical snapshot and does not provide a trustworthy CDC field. A production implementation would need source CDC, an ingestion timestamp, change log, or a documented full-snapshot comparison strategy with late-arrival handling.

## Reproducibility

See `sql/incremental/` for table setup, source hashing, MERGE, audit, and validation scripts. Run only in an authorized development dataset after checking the target schema.
