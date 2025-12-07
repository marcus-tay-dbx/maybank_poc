CREATE OR REFRESH STREAMING TABLE credit_bureau_bronze
TRIGGER ON UPDATE
AS
SELECT *
FROM STREAM read_files(
  '/Volumes/marcus_tay/dbdemos_fsi_credit/credit_raw_data/credit_bureau',
  format => 'json',
  inferColumnTypes => true,
  includeExistingFiles => false,     -- process only new files after creation
  maxFilesPerTrigger  => 50,         -- smaller micro-batches
  maxBytesPerTrigger  => '100m'      -- optional cap per micro-batch
);


-- CREATE OR REFRESH STREAMING TABLE credit_bureau_bronze
-- SCHEDULE CRON '0 * * * * ?' AT TIME ZONE 'Asia/Singapore'
-- AS
-- SELECT *
-- FROM STREAM read_files(
--   '/Volumes/marcus_tay/dbdemos_fsi_credit/credit_raw_data/credit_bureau',
--   format => 'json',
--   inferColumnTypes => true,
--   includeExistingFiles => false,     -- process only new files after creation
--   maxFilesPerTrigger  => 50,         -- smaller micro-batches
--   maxBytesPerTrigger  => '100m'      -- optional cap per micro-batch
-- );
