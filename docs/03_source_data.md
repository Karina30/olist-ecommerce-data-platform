# Source Data

The project uses the Olist Brazilian E-Commerce Public Dataset.\n\n**Dataset source:** [Olist Brazilian E-Commerce Public Dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). Download the files from the dataset page and place the required CSVs in `data/raw/` for local profiling.

## Source tables

| BigQuery RAW table | Source CSV | Grain |
|---|---|---|
| `customers` | `olist_customers_dataset.csv` | One customer record (`customer_id`) |
| `orders` | `olist_orders_dataset.csv` | One order (`order_id`) |
| `order_items` | `olist_order_items_dataset.csv` | One item within an order |
| `order_payments` | `olist_order_payments_dataset.csv` | One payment record |
| `order_reviews` | `olist_order_reviews_dataset.csv` | One review record |
| `products` | `olist_products_dataset.csv` | One product (`product_id`) |
| `sellers` | `olist_sellers_dataset.csv` | One seller (`seller_id`) |
| `geolocation` | `olist_geolocation_dataset.csv` | One geolocation record |
| `category_translation` | `product_category_name_translation.csv` | One category translation |

An additional prepared dataset, `orders_prepared.csv`, is loaded into `olist_raw.orders_prepared`.
