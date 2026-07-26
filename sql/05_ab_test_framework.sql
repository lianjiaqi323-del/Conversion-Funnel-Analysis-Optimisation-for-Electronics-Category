USE mini_program_mall;

-- Expected input:
-- experiment_exposure(visitor_id, variant, exposure_time)
-- eligible_session(visitor_id, session_id, viewed_product, expressed_interest,
--                  submitted_order, bounced)

WITH experiment_metrics AS (
  SELECT
    x.variant,
    COUNT(DISTINCT s.visitor_id) AS users,
    COUNT(DISTINCT CASE WHEN s.viewed_product = 1 THEN s.visitor_id END) AS viewers,
    COUNT(DISTINCT CASE WHEN s.expressed_interest = 1 THEN s.visitor_id END) AS interested_users,
    COUNT(DISTINCT CASE WHEN s.submitted_order = 1 THEN s.visitor_id END) AS purchasers,
    COUNT(DISTINCT CASE WHEN s.bounced = 1 THEN s.session_id END) AS bounced_sessions,
    COUNT(DISTINCT s.session_id) AS sessions
  FROM experiment_exposure x
  JOIN eligible_session s USING (visitor_id)
  GROUP BY x.variant
)
SELECT
  variant,
  users,
  interested_users / NULLIF(viewers, 0) AS interest_conversion_rate,
  purchasers / NULLIF(interested_users, 0) AS purchase_conversion_rate,
  bounced_sessions / NULLIF(sessions, 0) AS bounce_rate
FROM experiment_metrics;

