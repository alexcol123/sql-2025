-- =========================================================================
-- STAGE 10: The Union (Vertical Stacking)
-- =========================================================================
-- This query combines two different "slices" of the users table.
-- 💊 THE REALIZATION: We are creating a single list from two different 
-- search criteria.

SELECT *
FROM users
WHERE id < 3 -- Slice 1: The early adopters

UNION

SELECT *
FROM users
WHERE id > 6 -- Slice 2: The newcomers

-- Result: One single list containing both groups.