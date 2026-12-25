-- Idempotent MERGE for the Olist orders snapshot.
-- Source and target must both contain the eight RAW order columns plus row_hash.
MERGE `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental` AS T
USING `YOUR_GCP_PROJECT_ID.olist_pipeline_dev.orders_incremental_source` AS S
ON T.order_id = S.order_id
WHEN MATCHED AND T.row_hash != S.row_hash THEN
  UPDATE SET
    customer_id = S.customer_id,
    order_status = S.order_status,
    order_purchase_timestamp = S.order_purchase_timestamp,
    order_approved_at = S.order_approved_at,
    order_delivered_carrier_date = S.order_delivered_carrier_date,
    order_delivered_customer_date = S.order_delivered_customer_date,
    order_estimated_delivery_date = S.order_estimated_delivery_date,
    row_hash = S.row_hash
WHEN NOT MATCHED THEN
  INSERT (
    order_id, customer_id, order_status, order_purchase_timestamp,
    order_approved_at, order_delivered_carrier_date,
    order_delivered_customer_date, order_estimated_delivery_date, row_hash
  )
  VALUES (
    S.order_id, S.customer_id, S.order_status, S.order_purchase_timestamp,
    S.order_approved_at, S.order_delivered_carrier_date,
    S.order_delivered_customer_date, S.order_estimated_delivery_date, S.row_hash
  );
