# Source Profiling Results

The following results were recorded during local Pandas profiling of the nine source CSV files.

## Source volume

| Source table | Rows | Columns |
|---|---:|---:|
| Customers | 99,441 | 5 |
| Geolocation | 1,000,163 | 5 |
| Order items | 112,650 | 7 |
| Payments | 103,886 | 5 |
| Reviews | 99,224 | 7 |
| Orders | 99,441 | 8 |
| Products | 32,951 | 9 |
| Sellers | 3,095 | 4 |
| Category translation | 71 | 2 |

## Missing values

### Orders
- `order_approved_at`: 160
- `order_delivered_carrier_date`: 1,783
- `order_delivered_customer_date`: 2,965

### Reviews
- `review_comment_title`: 87,656
- `review_comment_message`: 58,247

### Products
- 610 missing values in each of:
  - `product_category_name`
  - `product_name_lenght`
  - `product_description_lenght`
  - `product_photos_qty`
- 2 missing values in each of:
  - `product_weight_g`
  - `product_length_cm`
  - `product_height_cm`
  - `product_width_cm`

Other source tables had no missing values in the recorded profiling run.

## Key observations
- `customer_unique_id` has 96,096 distinct values across 99,441 customer records.
- `order_items` uses a composite key: `(order_id, order_item_id)`.
- Payments and reviews can contain multiple records for an order.
- Geolocation contains 261,831 exact duplicate rows; see `05_data_quality.md`.

These are the observed profiling results from the supplied project notebook and project work notes. Re-run the notebook if the source files are replaced or changed.
