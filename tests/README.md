# Automated Tests

## Prepared-orders validation unit tests

`test_prepared_orders.py` uses small synthetic Pandas DataFrames. It does not require the Olist CSV files or a previously generated `orders_prepared.csv`.

The tests cover:
- Required prepared-order columns.
- Unique and non-null `order_id` values.
- Expected row count and expected orders without item records.
- Delivered-order delivery-day summary metrics.

## Run tests

From the repository root:

```bash
python -m unittest discover -s tests -v
```

The GitHub Actions workflow runs this same command with Python 3.12. The tests validate the reusable Python helper functions; BigQuery SQL and the live GCP pipeline are not executed by CI.
