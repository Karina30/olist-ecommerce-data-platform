# Looker Studio Dashboard

## Dashboard

**Name:** Olist E-Commerce Sales & Operations Dashboard

The dashboard is a completed reporting component of the project. It presents sales and operational metrics using BigQuery-backed reporting views.

## Reporting subjects

- Overall sales and order KPIs.
- Monthly sales trends.
- Product category performance.
- Seller performance.
- Order status distribution.
- Delivery performance.

## Data sources

The project history records six dashboard data sources:
- `v_overview_kpis`
- `v_monthly_sales`
- `v_category_sales`
- `v_seller_performance`
- `v_order_status`
- `v_delivery_performance`

The development pipeline separately validates six corresponding views in `olist_pipeline_dev`. Confirm the actual dataset associated with each live Looker Studio data source before documenting a connector as production-backed.

## Screenshot status

No Looker Studio screenshot is included in this ZIP. Add a screenshot only if the dashboard and its data are approved for public sharing. Redact personal/workspace identifiers and any restricted information before committing.

## Dashboard objectives

- Monitor overall sales performance.
- Analyse monthly sales trends.
- Identify high-performing product categories.
- Compare seller performance.
- Track order statuses.
- Review delivery performance.
