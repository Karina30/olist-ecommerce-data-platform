"""Unit tests for prepared orders validation using synthetic data.

Run from the project root with:
    python -m unittest discover -s tests -v
"""

import unittest
import pandas as pd

from src.validation import (
    REQUIRED_PREPARED_ORDER_COLUMNS,
    summarize_delivery_metrics,
    validate_prepared_orders,
    validate_prepared_orders_schema,
)


def _sample_orders_df() -> pd.DataFrame:
    return pd.DataFrame(
        {
            "order_id": ["ord-1", "ord-2", "ord-3", "ord-4"],
            "customer_id": ["cust-1", "cust-2", "cust-3", "cust-4"],
            "order_status": ["delivered", "delivered", "canceled", "processing"],
            "order_purchase_timestamp": [
                "2018-01-01 10:00:00",
                "2018-01-02 11:00:00",
                "2018-01-03 12:00:00",
                "2018-01-04 13:00:00",
            ],
            "delivery_days": [5.0, 9.0, None, None],
            "item_count": [2, 1, None, None],
            "order_total_value": [150.0, 80.0, None, None],
        }
    )


class TestPreparedOrdersValidation(unittest.TestCase):
    def test_schema_check_passes_for_complete_columns(self):
        df = _sample_orders_df()
        missing = validate_prepared_orders_schema(df)
        self.assertEqual(missing, ())
        self.assertTrue(set(REQUIRED_PREPARED_ORDER_COLUMNS).issubset(df.columns))

    def test_validation_passes_with_expected_unmatched_orders(self):
        df = _sample_orders_df()
        result = validate_prepared_orders(df, expected_row_count=4, expected_unmatched_orders=2)
        self.assertTrue(result.passed)
        self.assertEqual(result.unique_orders, 4)
        self.assertEqual(result.null_order_ids, 0)

    def test_validation_rejects_duplicate_order_ids(self):
        df = _sample_orders_df()
        df.loc[1, "order_id"] = "ord-1"
        with self.assertRaises(ValueError):
            validate_prepared_orders(df)


    def test_validation_rejects_null_order_ids(self):
        df = _sample_orders_df()
        df.loc[0, "order_id"] = None
        with self.assertRaises(ValueError):
            validate_prepared_orders(df)

    def test_validation_enforces_expected_row_count(self):
        df = _sample_orders_df()
        with self.assertRaises(AssertionError):
            validate_prepared_orders(df, expected_row_count=5)

    def test_validation_enforces_expected_unmatched_order_count(self):
        df = _sample_orders_df()
        with self.assertRaises(AssertionError):
            validate_prepared_orders(df, expected_unmatched_orders=3)

    def test_delivery_metrics_summary_for_delivered_orders(self):
        df = _sample_orders_df()
        metrics = summarize_delivery_metrics(df)
        self.assertEqual(metrics["count"], 2.0)
        self.assertEqual(metrics["mean_days"], 7.0)
        self.assertEqual(metrics["max_days"], 9.0)


if __name__ == "__main__":
    unittest.main()
