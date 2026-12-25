# BigQuery Performance and Cost Optimization

## Current position

The core batch pipeline and analytical views have been validated. Performance changes should be measured against the current implementation before being applied.

## Query design

- Select only required columns instead of using `SELECT *` in production transformations.
- Filter rows as early as practical.
- Avoid repeated scans of large source tables.
- Review join cardinality before joining one-to-many tables.
- Aggregate at the correct business grain.
- Use query execution details to inspect bytes processed and duration.

## Partitioning

Evaluate partitioning the sales fact table using a suitable DATE column derived from order purchase date. Confirm the exact column name, type and query filter patterns before creating a partitioned replacement.

## Clustering

Evaluate clustering on frequently filtered or joined identifiers such as:
- `customer_id`
- `product_id`
- `seller_id`

Choose clustering columns based on observed query patterns and benchmark results rather than assumptions.

## Cost review

Capture:
- Bytes processed per representative query.
- Query duration.
- Storage size.
- Repeated full-table scans.
- Partition and clustering effectiveness, if implemented.

## Change control

Do not replace the existing fact table solely to test optimization. Build a separate development copy, compare query results and performance, and promote changes only with appropriate approval.
