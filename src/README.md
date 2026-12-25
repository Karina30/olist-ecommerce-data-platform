# Source Code

`validation.py` contains reusable Pandas validation helpers for the prepared orders dataset and a small delivered-order metric summary.

The profiling and preparation workflow remains in `notebooks/01_data_profiling.ipynb`. BigQuery transformations, incremental processing, monitoring and performance experiments are implemented as SQL scripts under `sql/` and are documented under `docs/`.

## Module

- `validation.py` — required-column checks, null/duplicate order-key checks, expected row-count and unmatched-order checks, and delivered-order delivery-day summaries.

The unit tests in `tests/` use synthetic DataFrames and do not require source CSV files or GCP access.
