USE mini_program_mall;

DROP VIEW IF EXISTS vw_aipl_events;
CREATE VIEW vw_aipl_events AS
WITH ordered_orders AS (
  SELECT event_id,
         ROW_NUMBER() OVER (
           PARTITION BY visitor_id ORDER BY event_time, event_id
         ) AS order_number
  FROM dwd_user_event_log_clean
  WHERE event_type = 'order_submit'
)
SELECT
  e.*,
  CASE
    WHEN e.event_type = 'product_view' THEN 'A'
    WHEN e.event_type IN ('wishlist_add', 'cart_add') THEN 'I'
    WHEN e.event_type = 'order_submit' AND o.order_number = 1 THEN 'P'
    WHEN e.event_type = 'order_submit' AND o.order_number >= 2 THEN 'L'
  END AS aipl_stage
FROM dwd_user_event_log_clean e
LEFT JOIN ordered_orders o USING (event_id);

WITH counts AS (
  SELECT
    SUM(aipl_stage = 'A') AS awareness,
    SUM(aipl_stage = 'I') AS interest,
    SUM(aipl_stage = 'P') AS purchase,
    SUM(aipl_stage = 'L') AS loyalty
  FROM vw_aipl_events
)
SELECT 'Awareness -> Interest' AS transition,
       awareness AS stage_value,
       interest AS next_stage_value,
       interest / NULLIF(awareness, 0) AS conversion_rate
FROM counts
UNION ALL
SELECT 'Interest -> Purchase', interest, purchase,
       purchase / NULLIF(interest, 0)
FROM counts
UNION ALL
SELECT 'Purchase -> Loyalty', purchase, loyalty,
       loyalty / NULLIF(purchase, 0)
FROM counts;

