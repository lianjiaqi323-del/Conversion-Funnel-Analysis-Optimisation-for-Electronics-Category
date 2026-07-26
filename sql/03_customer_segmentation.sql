USE mini_program_mall;

WITH customer_metrics AS (
  SELECT
    visitor_id,
    DATEDIFF(MAX(event_date), MAX(CASE WHEN event_type = 'order_submit' THEN event_date END)) AS recency,
    SUM(event_type IN ('wishlist_add', 'cart_add')) AS interest_events,
    SUM(event_type = 'order_submit') AS frequency,
    COUNT(DISTINCT event_date) AS active_days
  FROM dwd_user_event_log_clean
  GROUP BY visitor_id
),
scored AS (
  SELECT *,
    NTILE(5) OVER (ORDER BY recency DESC) AS r_score,
    NTILE(5) OVER (ORDER BY frequency) AS f_score,
    NTILE(5) OVER (ORDER BY interest_events) AS m_score
  FROM customer_metrics
  WHERE frequency > 0
)
SELECT
  CASE
    WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
    WHEN r_score >= 3 AND f_score >= 3 THEN 'Potential loyalists'
    WHEN r_score <= 2 AND f_score >= 4 THEN 'At risk'
    WHEN r_score >= 4 AND f_score <= 2 THEN 'New or promising'
    ELSE 'Development segment'
  END AS customer_segment,
  COUNT(*) AS users,
  ROUND(AVG(recency), 2) AS avg_recency,
  ROUND(AVG(frequency), 2) AS avg_frequency,
  ROUND(AVG(interest_events), 2) AS avg_interest_events
FROM scored
GROUP BY customer_segment
ORDER BY users DESC;

