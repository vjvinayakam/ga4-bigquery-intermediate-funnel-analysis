SELECT
  COUNT(*) AS total_sessions,
  SUM(step_view_item) AS sessions_with_view_item,
  SUM(step_add_to_cart) AS sessions_with_add_to_cart,
  SUM(step_purchase) AS sessions_with_purchase
FROM (
  

WITH session_events AS (
  SELECT
    user_pseudo_id,
    (SELECT value.int_value
     FROM UNNEST(event_params)
     WHERE key = 'ga_session_id') AS session_id,
    event_name
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE (SELECT value.int_value
         FROM UNNEST(event_params)
         WHERE key = 'ga_session_id') IS NOT NULL
)

SELECT
  user_pseudo_id,
  session_id,

 
  MAX(CASE WHEN event_name = 'session_start' THEN 1 ELSE 0 END) AS step_session_start,
  MAX(CASE WHEN event_name = 'view_item' THEN 1 ELSE 0 END) AS step_view_item,
  MAX(CASE WHEN event_name = 'add_to_cart' THEN 1 ELSE 0 END) AS step_add_to_cart,
  MAX(CASE WHEN event_name = 'begin_checkout' THEN 1 ELSE 0 END) AS step_begin_checkout,
  MAX(CASE WHEN event_name = 'purchase' THEN 1 ELSE 0 END) AS step_purchase

FROM session_events
GROUP BY user_pseudo_id, session_id

);
