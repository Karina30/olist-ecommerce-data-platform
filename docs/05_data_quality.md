# Data Quality Findings and Rules

## Rules
- Preserve raw source files unchanged.
- Validate primary keys at their actual table grain.
- Validate foreign-key relationships before joining tables.
- Retain NULL values when they represent unavailable or inapplicable information.
- Investigate duplicates before removing them.
- Convert date/time and numeric fields explicitly in staging.
- Validate row counts and keys after transformations.

## Prepared orders
- Rows: 99,441
- Columns: 11
- Duplicate `order_id`: 0
- Orders without matching order items: 775
- Missing `item_count`: 775
- Missing `order_total_value`: 775
- Missing values are retained as NULL rather than replaced with zero.
- `order_total_value` is the sum of item price plus freight for each order.

The 775 orders without item records were observed with this status distribution:
- unavailable: 603
- canceled: 164
- created: 5
- invoiced: 2
- shipped: 1

## Key and relationship observations
- `customer_id`, `order_id`, `product_id`, and `seller_id` are unique in their respective source tables.
- `customer_unique_id` is not unique in the customer records.
- `order_items` must be identified by the composite key `(order_id, order_item_id)`.
- An order can have multiple item, payment, or review records.
- The previously profiled relationships orders-to-customers, items-to-orders, items-to-products, and items-to-sellers had no unmatched rows.

## Geolocation
- Rows: 1,000,163
- Unique ZIP prefixes: 19,015
- Exact duplicate rows: 261,831 (26.18%)
- Duplicate ZIP-coordinate combinations: 280,009
- ZIP prefixes with multiple coordinate combinations: 17,781
- Missing values: 0

ZIP prefix alone is not a unique key. Geolocation duplicates are retained; do not deduplicate without a documented business rule.

## Reporting caveat
`fact_sales` is at order-item grain. Any order-level metric such as average delivery days must first be reduced to one row per order; otherwise orders with more items receive more weight in the average.
