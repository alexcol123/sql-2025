-- ALTER TABLE users
-- ALTER COLUMN  full_name SET NOT NULL,
-- ALTER COLUMN  current_status SET NOT NULL
-- 1. Fill in missing names with a placeholder
UPDATE users
SET full_name = 'Unknown User'
WHERE full_name IS NULL;
-- -- 2. Fill in missing status with a default
UPDATE users
SET current_status = 'unemployed'
WHERE current_status IS NULL;
-- -- 3. NOW run your ALTER command
ALTER TABLE users
ALTER COLUMN full_name
SET NOT NULL,
  ALTER COLUMN current_status
SET NOT NULL;