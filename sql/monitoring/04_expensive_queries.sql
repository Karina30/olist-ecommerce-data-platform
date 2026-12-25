-- Top successful query jobs by bytes processed during the last seven days.
SELECT
  creation_time,
  job_id,
  user_email,
  statement_type,
  ROUND(total_bytes_processed / POW(1024, 3), 3) AS bytes_processed_gib,
  total_slot_ms,
  TIMESTAMP_DIFF(end_time, start_time, SECOND) AS duration_seconds
FROM `region-asia-south1`.INFORMATION_SCHEMA.JOBS_BY_PROJECT
WHERE creation_time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY)
  AND job_type = 'QUERY'
  AND state = 'DONE'
  AND error_result IS NULL
ORDER BY total_bytes_processed DESC
LIMIT 20;
