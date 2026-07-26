-- Portfolio schema only. Confidential event-level records are not included.
CREATE DATABASE IF NOT EXISTS mini_program_mall
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;
USE mini_program_mall;

CREATE TABLE IF NOT EXISTS dwd_user_event_log (
  event_id BIGINT PRIMARY KEY,
  visitor_id VARCHAR(32) NOT NULL,
  product_id VARCHAR(32) NOT NULL,
  category_code VARCHAR(32) NOT NULL,
  event_type VARCHAR(32) NOT NULL,
  event_time DATETIME NOT NULL,
  event_date DATE NOT NULL,
  event_hour TINYINT NOT NULL,
  weekday_no TINYINT NOT NULL,
  INDEX idx_event_date (event_date),
  INDEX idx_visitor_time (visitor_id, event_time),
  INDEX idx_product_event (product_id, event_type),
  INDEX idx_category_event (category_code, event_type)
);

CREATE TABLE IF NOT EXISTS dim_user_profile (
  visitor_id VARCHAR(32) PRIMARY KEY,
  register_channel VARCHAR(32) NOT NULL,
  user_type VARCHAR(32) NOT NULL,
  city_tier VARCHAR(32) NOT NULL
);

CREATE TABLE IF NOT EXISTS dim_product_info (
  product_id VARCHAR(32) PRIMARY KEY,
  category_code VARCHAR(32) NOT NULL,
  price_band VARCHAR(32) NOT NULL,
  product_status VARCHAR(32) NOT NULL,
  launch_month VARCHAR(7) NOT NULL
);

CREATE TABLE IF NOT EXISTS dim_category_info (
  category_code VARCHAR(32) PRIMARY KEY,
  category_name VARCHAR(32) NOT NULL,
  category_group VARCHAR(32) NOT NULL
);

