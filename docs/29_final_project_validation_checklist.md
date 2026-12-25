# Final Project Validation Checklist

## Data and modelling

- [ ] Reconfirm source row counts in BigQuery.
- [ ] Reconfirm all ten staging tables and expected schemas.
- [ ] Reconfirm GOLD dimension row counts and `fact_sales` row count.
- [ ] Reconfirm fact grain `(order_id, order_item_id)` and no duplicate composite keys.
- [ ] Reconfirm all six MARTS views and expected output.

## Orchestration

- [ ] Open `olist_ecommerce_data_pipeline`.
- [ ] Verify all 40 tasks and dependency graph.
- [ ] Capture a genuine successful execution screenshot and run metadata if permitted.
- [ ] Confirm final gate result.

## Incremental and operations

- [ ] Review control and audit records.
- [ ] Verify idempotent rerun and controlled update test evidence.
- [ ] Reconfirm CDC limitation is stated.
- [ ] Review monitoring views and recent job history.
- [ ] Record actual performance benchmark values, or leave them explicitly unreported.

## Reporting

- [ ] Open the Looker Studio dashboard.
- [ ] Confirm KPI, order status and delivery performance visuals.
- [ ] Capture screenshots only if sharing is permitted.

## Repository hygiene

- [ ] Remove `__pycache__`, `.pyc`, temporary files and macOS metadata.
- [ ] Confirm `.gitignore` excludes data and secrets.
- [ ] Run automated tests locally.
- [ ] Review every SQL script for project and dataset targeting.
- [ ] Review README links and documentation index.
- [ ] Do not upload raw/processed customer-level data to a public repository.

## Repository replacement / publication

- [ ] Review the GitHub diff before replacing the existing repository files.
- [ ] Confirm raw/processed CSVs, credentials and restricted screenshots are not staged.
- [ ] Confirm no office-confidential identifiers are included.
- [ ] Push the corrected files to the existing repository.
- [ ] Confirm GitHub Actions passes on the default branch.
- [ ] Review the public repository in a signed-out/private browser session.
- [ ] Update the resume project link only after confirming the repository contents.
