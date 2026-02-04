-- ALTER TABLE employers
-- ALTER COLUMN yearly_revenue SET DATA TYPE NUMERIC(5,2)
-- USING yearly_revenue::NUMERIC(5,2);



-- to check if it change


-- SELECT 
--     column_name, 
--     data_type, 
--     numeric_precision, -- This should be 5
--     numeric_scale     -- This should be 2
-- FROM information_schema.columns
-- WHERE table_name = 'employers' 
--   AND column_name = 'yearly_revenue';


-- Taks: on the  users table conver the , fullname form VARCHAR(200) to VARCHAR(300)
-- SELECT * FROM users

-- ALTER TABLE users
-- ALTER COLUMN full_name SET DATA TYPE VARCHAR(300)

SELECT column_name, character_maximum_length 
FROM information_schema.columns 
WHERE table_name = 'users' AND column_name = 'full_name';