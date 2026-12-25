# Data Modelling

## GOLD dimensional model

```mermaid
flowchart TB
    F[(fact_sales<br/>one row per order item)]
    C[dim_customer] --- F
    P[dim_product] --- F
    S[dim_seller] --- F
    D[dim_date] --- F
```

This is a logical explanatory star-schema diagram. Confirm live table columns and join keys in BigQuery metadata before reusing the model.

## Fact table

**Table:** `fact_sales`  
**Grain:** one row per order item.  
**Composite grain key:** `(order_id, order_item_id)`.

Important identifiers:
- `order_id`
- `order_item_id`
- `customer_id`
- `product_id`
- `seller_id`
- `date_key`

Measures:
- `price`
- `freight_value`
- `item_total_value`

`item_total_value = price + freight_value`.

## Dimensions

| Dimension | Grain | Purpose |
|---|---|---|
| `dim_customer` | One row per `customer_id` | Customer identifiers and location |
| `dim_product` | One row per `product_id` | Product attributes and English category |
| `dim_seller` | One row per `seller_id` | Seller identifiers and location |
| `dim_date` | One row per calendar date | Calendar attributes derived from purchase dates |

## Modelling decisions

- Preserve the order-item grain in `fact_sales`.
- Use the customer, product, seller and date dimensions for descriptive context.
- Do not sum order-level `order_total_value` after joining it to the item-grain fact because the order total repeats across items.
- Payments and reviews can have multiple records per order and must not be joined without accounting for their source grain.
- Calculate order-level delivery metrics after reducing the fact data to one row per order.

## Validation

Expected row counts from project validation:
- `dim_customer`: 99,441.
- `dim_product`: 32,951.
- `dim_seller`: 3,095.
- `fact_sales`: 112,650.

Confirm exact live column names and data types through BigQuery metadata before reusing SQL scripts.
