# Date Dimension

## Grain
One row represents one calendar date.

## Key
- `date_key` in `YYYYMMDD` integer format.

## Attributes
- `full_date`
- `year`
- `quarter`
- `month`
- `month_name`
- `day`
- `day_of_week`
- `day_name`
- `iso_week`

The dimension is generated across the minimum and maximum order purchase dates available in the staging orders table.
