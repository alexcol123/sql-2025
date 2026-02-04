-- =========================================================================
-- STAGE 9: The Cross Join (The Cartesian Product)
-- =========================================================================
-- This query creates every possible combination of Users and Addresses.
-- 💊 THE REALIZATION: Use this only when you need to see "All Possibilities."

SELECT * 
FROM users AS u
CROSS JOIN addresses AS a;

-- NOTE: This is the same as writing:
-- SELECT * FROM users, addresses;