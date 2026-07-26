USE mini_program_mall;

WITH channel_funnel AS (
  SELECT
    u.register_channel,
    COUNT(DISTINCT e.visitor_id) AS users,
    SUM(e.event_type = 'product_view') AS awareness,
    SUM(e.event_type IN ('wishlist_add', 'cart_add')) AS interest,
    SUM(e.event_type = 'order_submit') AS purchases
  FROM dwd_user_event_log_clean e
  JOIN dim_user_profile u USING (visitor_id)
  GROUP BY u.register_channel
)
SELECT *,
       interest / NULLIF(awareness, 0) AS awareness_to_interest,
       purchases / NULLIF(interest, 0) AS interest_to_purchase
FROM channel_funnel
ORDER BY awareness DESC;

WITH product_funnel AS (
  SELECT
    p.product_id,
    p.price_band,
    p.product_status,
    c.category_group,
    SUM(e.event_type = 'product_view') AS awareness,
    SUM(e.event_type IN ('wishlist_add', 'cart_add')) AS interest,
    SUM(e.event_type = 'order_submit') AS purchases
  FROM dwd_user_event_log_clean e
  JOIN dim_product_info p USING (product_id)
  JOIN dim_category_info c USING (category_code)
  GROUP BY p.product_id, p.price_band, p.product_status, c.category_group
)
SELECT *,
       interest / NULLIF(awareness, 0) AS awareness_to_interest,
       purchases / NULLIF(interest, 0) AS interest_to_purchase
FROM product_funnel
WHERE category_group = 'digital_accessory'
ORDER BY awareness DESC;

