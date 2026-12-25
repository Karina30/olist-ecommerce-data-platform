# Google Cloud Storage

## Configuration recorded during setup
- Location: `asia-south1`
- Storage class: Standard
- Access control: Uniform bucket-level access
- Public access: Prevented
- Upload method: Google Cloud Console (browser)

The exact bucket name should be copied from the active GCP project before publishing this repository. Earlier working notes contained inconsistent bucket-name examples, so this document intentionally does not guess the name.

## Object layout

```text
gs://<your-bucket>/
├── raw/
│   ├── olist_customers_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
└── processed/
    └── orders/
        └── orders_prepared.csv
```

## Verification
The raw CSV files and prepared orders file were uploaded and verified in the bucket through the Cloud Console.
