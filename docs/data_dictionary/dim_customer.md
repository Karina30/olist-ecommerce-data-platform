# Customer Dimension

## Grain
One row represents one source customer record.

## Source
`olist_customers_dataset.csv`

## Key Fields
- `customer_id`
- `customer_unique_id`

## Attributes
- `customer_city`
- `customer_state`
- `customer_zip_code_prefix`

## Design Note
Preserve both customer identifiers to support order relationships and customer-level analysis.
