# Pipeline Testing and Data Quality

## Testing approach

The project uses Python profiling and SQL validation at multiple data layers. The BigQuery development pipeline organizes checks into 40 tasks.

## Validation categories

1. Source table availability and row counts.
2. Null and duplicate key checks at the correct table grain.
3. Foreign-key relationship checks.
4. Staging row-count and field-standardization checks.
5. Fact table grain and row-count checks.
6. Negative and invalid sales measure checks.
7. Category coverage checks.
8. MARTS view inventory and populated-data checks.
9. Final pipeline quality gate.

## Important source observations

- `customer_unique_id` is not unique across customer records.
- `order_items` is identified by `(order_id, order_item_id)`.
- Payments and reviews may contain multiple records per order.
- `review_id` alone is not unique; the composite `(review_id, order_id)` is the appropriate review identity observed in profiling.
- Geolocation has 261,831 exact duplicate rows; duplicates are retained until a business rule is defined.
- 775 prepared orders have no matching item records; their item count and order total remain NULL.

## Recorded pipeline result

The project execution history records all 40 BigQuery development pipeline tasks as passed, with validation queries returning expected outputs.

The final MARTS validation expects six views. The final quality gate checks the key dimension/fact counts and populated MARTS views.

## Evidence

This ZIP does not contain live GCP execution screenshots. The stage-level Mermaid diagram in `docs/06_architecture.md` is explanatory only. If permitted, add genuine screenshots from the BigQuery console for:
- Complete pipeline DAG.
- Successful full execution.
- Final gate output.
- MARTS validation output.

Record execution IDs and timestamps from the live console; do not estimate them.

## Synthetic Unit Tests

Run `python -m unittest discover -s tests -v` from the project root. Tests use synthetic DataFrames via `src/validation.py` so CI runs deterministically without external Olist CSVs.
