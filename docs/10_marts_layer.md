# MARTS Layer

## Purpose

The MARTS layer exposes business-facing BigQuery views built from curated GOLD tables. It separates reporting logic from the underlying dimensional model and provides reusable query definitions for dashboards.

## Existing reporting dataset

- Dataset: `olist_marts`
- Location: `asia-south1`

The repository's original MARTS SQL scripts define:
- `v_monthly_sales`
- `v_category_sales`
- `v_seller_performance`
- `v_order_status`
- `v_delivery_performance`

## Development pipeline MARTS

The 40-task BigQuery development pipeline creates and validates six views in `olist_pipeline_dev`:
- `v_overview_kpis`
- `v_monthly_sales`
- `v_category_sales`
- `v_seller_performance`
- `v_order_status`
- `v_delivery_performance`

The development inventory check expects six views, and the data validation check expects all six to return rows. The project execution history records the expected outputs and successful pipeline tasks.

## Delivery metric interpretation

The fact table is at order-item grain. Delivery metrics must be calculated after reducing the fact table to one row per order, so orders with more items do not receive extra weight in an average.

An earlier recorded result showed canceled orders with non-NULL delivery durations. Treat that as a data-quality investigation item, not a published KPI definition. Reconcile status and delivery timestamps at order grain before publishing the metric.

## Benefits

- Reusable SQL logic.
- Consistent reporting definitions.
- Easier dashboard integration.
- Separation of transformations and reporting.
