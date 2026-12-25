# Data Model

## Source grain

| Table | Grain |
|---|---|
| Customers | One row per `customer_id` |
| Orders | One row per `order_id` |
| Order items | One row per `(order_id, order_item_id)` |
| Products | One row per `product_id` |
| Sellers | One row per `seller_id` |
| Payments | One payment record |
| Reviews | One review record |
| Geolocation | One geolocation record |
| Category translation | One category mapping |

## Gold model

The Gold layer follows a star-schema design.

### Dimensions
- `dim_customer`: customer identifiers and location attributes.
- `dim_product`: product attributes and English category mapping.
- `dim_seller`: seller identifiers and location attributes.
- `dim_date`: calendar attributes derived from order purchase dates.

### Fact
- `fact_sales`: one row per order item.

### Fact keys
- `order_id`
- `order_item_id`
- `customer_id`
- `product_id`
- `seller_id`
- `date_key`

### Measures
- `price`
- `freight_value`
- `item_total_value`

`item_total_value = price + freight_value`.

Do not sum `order_total_value` after joining it to the item-grain fact table because the order-level total repeats on each item row.
