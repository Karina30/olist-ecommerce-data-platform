# BigQuery Performance Benchmark

## Experiment

An isolated table `olist_pipeline_dev.orders_incremental_optimized` was created with date partitioning on the cast purchase timestamp and clustering by `customer_id`. The original `orders_incremental` table was retained.

## Benchmark method

Run equivalent filtered aggregations against both tables using the scripts in `sql/performance/`. Compare:

- Total bytes processed.
- Slot milliseconds.
- Elapsed duration.
- Cache hit status.
- Query plan and partition pruning.
- Result equivalence.

## Results capture

| Metric | Original table | Optimized table |
|---|---:|---:|
| Bytes processed | Add measured value | Add measured value |
| Duration (seconds) | Add measured value | Add measured value |
| Slot milliseconds | Add measured value | Add measured value |
| Result rows | Verify | Verify |

Do not fill this table with estimated values. Capture each value from the corresponding BigQuery job details. Run each query separately and account for cache effects.

## Conclusion

Partitioning and clustering are documented as an experiment. No performance improvement is claimed until actual comparable measurements are recorded. The optimized table is not a replacement for the original development target.
