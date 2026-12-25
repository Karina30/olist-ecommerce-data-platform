# Incremental Pipeline Design and Implemented Proof of Concept

## Status

The design was implemented as a development-only snapshot-based incremental proof of concept for the Olist orders table. It is not a CDC implementation.

## Components

| Component | Development object | Purpose |
|---|---|---|
| Source snapshot | `orders_incremental_source` | Source rows plus SHA-256 row hash |
| Target | `orders_incremental` | Idempotent MERGE destination |
| Control | `etl_control` | Last observed watermark and run status |
| Audit | `etl_audit` | Run timestamps, counts and status |

## Key design choices

- Business key: `order_id`.
- Change detection: `TO_HEX(SHA256(TO_JSON_STRING(o)))`.
- Insert/update behavior: MERGE only when a new key appears or the row hash changes.
- Control watermark: maximum observed `order_purchase_timestamp`.
- Watermark limitation: purchase timestamp is not a reliable modification timestamp; changes to old orders can be missed by timestamp-only extraction.

## Recorded test outcomes

- Initial target load: 99,441 rows.
- Unchanged rerun: 0 inserts and 0 updates expected and verified.
- Controlled update test: exactly one changed test record was applied.
- Temporary test objects were removed after validation.

## Production acceptance gaps

A production-grade incremental pipeline would still require a reliable source change feed or a defined periodic full-snapshot reconciliation, explicit late-arrival strategy, operational alerting, approved scheduling, and measured recovery objectives.
