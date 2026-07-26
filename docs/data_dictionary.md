# Data dictionary

The original source data is not distributed. The SQL expects the following anonymised tables.

## `dwd_user_event_log`

| Field | Type | Description |
|---|---|---|
| `event_id` | BIGINT | Unique event identifier |
| `visitor_id` | VARCHAR(32) | Anonymised visitor identifier |
| `product_id` | VARCHAR(32) | Anonymised product identifier |
| `category_code` | VARCHAR(32) | Anonymised category identifier |
| `event_type` | VARCHAR(32) | `product_view`, `wishlist_add`, `cart_add`, or `order_submit` |
| `event_time` | DATETIME | Shifted event timestamp |
| `event_date` | DATE | Shifted event date |
| `event_hour` | TINYINT | Hour from 0 to 23 |
| `weekday_no` | TINYINT | ISO-style weekday from 1 to 7 |

## `dim_user_profile`

| Field | Type | Description |
|---|---|---|
| `visitor_id` | VARCHAR(32) | Anonymised visitor identifier |
| `register_channel` | VARCHAR(32) | Acquisition or registration channel |
| `user_type` | VARCHAR(32) | Visitor lifecycle type |
| `city_tier` | VARCHAR(32) | Aggregated city tier |

## `dim_product_info`

| Field | Type | Description |
|---|---|---|
| `product_id` | VARCHAR(32) | Anonymised product identifier |
| `category_code` | VARCHAR(32) | Anonymised category identifier |
| `price_band` | VARCHAR(32) | Aggregated price band |
| `product_status` | VARCHAR(32) | Product lifecycle or campaign status |
| `launch_month` | VARCHAR(7) | Shifted launch month |

## `dim_category_info`

| Field | Type | Description |
|---|---|---|
| `category_code` | VARCHAR(32) | Anonymised category identifier |
| `category_name` | VARCHAR(32) | Generalised category name |
| `category_group` | VARCHAR(32) | High-level category group |

The electronics portfolio view uses `category_group = 'digital_accessory'`.

