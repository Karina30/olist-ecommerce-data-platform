# Transformation Rules

## Raw data
- Raw source files and RAW BigQuery tables are preserved.
- Do not overwrite raw source files during cleaning or transformation.

## Orders
- Convert lifecycle timestamps to BigQuery TIMESTAMP.
- `delivery_days` is the elapsed time between purchase and customer delivery.
- Preserve missing lifecycle timestamps.
- `item_count` is the number of order items associated with an order.
- `order_total_value` is the sum of `price + freight_value` across an order's items.
- Retain NULL item counts and order totals for orders without matching item records.

## Order items
- Preserve the composite grain `(order_id, order_item_id)`.
- Convert shipping limit timestamp and monetary fields to appropriate types.
- `item_total_value = price + freight_value`.

## Payments and reviews
- Preserve payment-record and review-record grain.
- Do not assume one payment or one review per order.
- Keep missing review text as NULL; a review may have no written comment.

## Products
- Correct source field names `product_name_lenght` and `product_description_lenght` to `product_name_length` and `product_description_length` in staging.
- Join category translation using `product_category_name`.
- Investigate missing product attributes before imputation or deletion.

## Geolocation
- Retain duplicate records.
- ZIP prefix alone is not a unique key.
- Define a business rule before deduplication.

## Fact and reporting
- `fact_sales` contains one row per order item.
- Use item-level `item_total_value` for item-grain sales.
- Do not sum order-level totals repeated across fact rows.
- Calculate order-level delivery averages from one row per order.
