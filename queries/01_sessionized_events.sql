

SELECT
  user_pseudo_id,

  -- Extract GA session ID
  (SELECT value.int_value
   FROM UNNEST(event_params)
   WHERE key = 'ga_session_id') AS session_id,

  event_name,
  event_timestamp,

  traffic_source.source AS source,
  traffic_source.medium AS medium

FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`


WHERE (SELECT value.int_value
       FROM UNNEST(event_params)
       WHERE key = 'ga_session_id') IS NOT NULL;
