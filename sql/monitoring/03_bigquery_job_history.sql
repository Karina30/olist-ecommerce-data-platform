-- Recent project query jobs. Run in the asia-south1 location.
SELECT
  creation_time,
  job_id,
  user_email,
  statement_type,
  state,
  total_bytes_processed,
  ROUND(total_bytes_processed / POW(1024, 3), 3) AS bytes_processed_gib,
  total_slot_ms,
  TIMESTAMP_DIFF(end_time, start_time, SECOND) AS duration_seconds,
  error_result.message AS error_message
FROM `region-asia-south1`.INFORMATION_SCHEMA.JOBS_BY_PROJECT
WHERE creation_time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY)
  AND job_type = 'QUERY'
ORDER BY creation_time DESC;
