USE mini_program_mall;

SELECT
  COUNT(*) AS event_count,
  COUNT(DISTINCT visitor_id) AS visitor_count,
  COUNT(DISTINCT product_id) AS product_count,
  COUNT(DISTINCT category_code) AS category_count
FROM dwd_user_event_log;

SELECT visitor_id, product_id, event_time, COUNT(*) AS duplicate_count
FROM dwd_user_event_log
GROUP BY visitor_id, product_id, event_time
HAVING COUNT(*) > 1;

SELECT
  SUM(visitor_id IS NULL) AS null_visitor_ids,
  SUM(product_id IS NULL) AS null_product_ids,
  SUM(category_code IS NULL) AS null_category_codes,
  SUM(event_type IS NULL) AS null_event_types,
  SUM(event_time IS NULL) AS null_event_times
FROM dwd_user_event_log;

DROP TABLE IF EXISTS dwd_user_event_log_clean;
CREATE TABLE dwd_user_event_log_clean AS
SELECT *
FROM (
  SELECT e.*,
         ROW_NUMBER() OVER (
           PARTITION BY visitor_id, product_id, event_time
           ORDER BY event_id
         ) AS duplicate_rank
  FROM dwd_user_event_log e
) ranked
WHERE duplicate_rank = 1
  AND event_date BETWEEN '2079-11-25' AND '2079-12-03';

ALTER TABLE dwd_user_event_log_clean DROP COLUMN duplicate_rank;

