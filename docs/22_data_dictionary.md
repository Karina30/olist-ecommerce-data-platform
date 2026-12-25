# Data Dictionary

This document summarizes the main analytical model. Confirm exact column names and BigQuery data types from the live schema before using this as a physical schema contract.

## `fact_sales`

| Column | Business meaning | Role |
|---|---|---|
| `order_id` | Source order identifier | Composite grain key |
| `order_item_id` | Item sequence within order | Composite grain key |
| `customer_id` | Customer identifier | Dimension key |
| `product_id` | Product identifier | Dimension key |
| `seller_id` | Seller identifier | Dimension key |
| `date_key` | Purchase date key | Dimension key |
| `price` | Item selling price | Measure |
| `freight_value` | Item freight amount | Measure |
| `item_total_value` | Price plus freight | Derived measure |

## `dim_customer`

| Column | Business meaning |
|---|---|
| `customer_id` | Customer record identifier |
| `customer_unique_id` | Customer identity across records |
| `customer_city` | Customer city |
| `customer_state` | Customer state |
| `customer_zip_code_prefix` | Customer ZIP prefix |

## `dim_product`

| Column | Business meaning |
|---|---|
| `product_id` | Product identifier |
| `product_category_name` | Source category |
| `product_category_name_english` | English category translation |
| Product descriptive fields | Product name length, description length and photo count |
| Product physical fields | Weight and dimensions |

## `dim_seller`

| Column | Business meaning |
|---|---|
| `seller_id` | Seller identifier |
| `seller_zip_code_prefix` | Seller ZIP prefix |
| `seller_city` | Seller city |
| `seller_state` | Seller state |

## `dim_date`

| Column | Business meaning |
|---|---|
| `date_key` | Integer date key in `YYYYMMDD` format |
| `full_date` | Calendar date |
| `year` | Calendar year |
| `quarter` | Calendar quarter |
| `month` | Month number |
| `month_name` | Month label |
| `day` | Day of month |
| `day_of_week` | Day number |
| `day_name` | Day label |
| `iso_week` | ISO week number |

See `data_dictionary/` for the dimension/fact descriptions. This is a business-level dictionary; live BigQuery metadata remains authoritative for physical data types and nullability.
