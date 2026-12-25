"""Synthetic and pre-load validation helpers for Olist orders data."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Sequence
import pandas as pd


REQUIRED_PREPARED_ORDER_COLUMNS: tuple[str, ...] = (
    "order_id",
    "customer_id",
    "order_status",
    "order_purchase_timestamp",
    "delivery_days",
    "item_count",
    "order_total_value",
)


@dataclass(frozen=True)
class ValidationResult:
    """Summary of a dataset validation run."""

    row_count: int
    unique_orders: int
    null_order_ids: int
    orders_without_items: int
    missing_columns: tuple[str, ...]

    @property
    def passed(self) -> bool:
        return (
            self.row_count > 0
            and self.null_order_ids == 0
            and self.unique_orders == self.row_count
            and len(self.missing_columns) == 0
        )


def validate_prepared_orders_schema(
    df: pd.DataFrame,
    required_columns: Sequence[str] = REQUIRED_PREPARED_ORDER_COLUMNS,
) -> tuple[str, ...]:
    """Return any required columns missing from ``df``."""
    present = set(df.columns)
    return tuple(col for col in required_columns if col not in present)


def validate_prepared_orders(
    df: pd.DataFrame,
    expected_row_count: int | None = None,
    expected_unmatched_orders: int | None = None,
) -> ValidationResult:
    """Validate prepared orders DataFrame integrity, uniqueness, and nulls."""
    missing = validate_prepared_orders_schema(df)
    row_count = int(len(df))
    null_order_ids = int(df["order_id"].isna().sum()) if "order_id" in df.columns else row_count
    unique_orders = int(df["order_id"].nunique(dropna=True)) if "order_id" in df.columns else 0

    if "item_count" in df.columns and "order_total_value" in df.columns:
        unmatched_mask = df["item_count"].isna() & df["order_total_value"].isna()
        orders_without_items = int(unmatched_mask.sum())
    else:
        orders_without_items = 0

    result = ValidationResult(
        row_count=row_count,
        unique_orders=unique_orders,
        null_order_ids=null_order_ids,
        orders_without_items=orders_without_items,
        missing_columns=missing,
    )

    if missing:
        raise ValueError(f"Missing required columns: {list(missing)}")
    if null_order_ids > 0:
        raise ValueError(f"Found {null_order_ids} null order_id values")
    if unique_orders != row_count:
        raise ValueError(f"Duplicate order_id values detected: {row_count} rows vs {unique_orders} unique")
    if expected_row_count is not None and row_count != expected_row_count:
        raise AssertionError(f"Expected {expected_row_count} rows, got {row_count}")
    if expected_unmatched_orders is not None and orders_without_items != expected_unmatched_orders:
        raise AssertionError(
            f"Expected {expected_unmatched_orders} orders without items, got {orders_without_items}"
        )

    return result


def summarize_delivery_metrics(df: pd.DataFrame) -> dict[str, float]:
    """Compute basic delivery-day metrics on delivered orders."""
    if "order_status" not in df.columns or "delivery_days" not in df.columns:
        raise ValueError("DataFrame must include order_status and delivery_days columns")
    delivered = df[df["order_status"] == "delivered"]["delivery_days"].dropna()
    if delivered.empty:
        return {"count": 0.0, "mean_days": 0.0, "max_days": 0.0}
    return {
        "count": float(len(delivered)),
        "mean_days": float(delivered.mean()),
        "max_days": float(delivered.max()),
    }
