-- -- =========================================================================
-- -- TASK: How to calculate the difference between dates correctly?
-- -- =========================================================================
-- -- Subtracting dates results in an INTEGER (number of days).
-- -- Watch out: If the first date is BEFORE the second, you get a negative number!
-- -- ❌ WRONG LOGIC: Includes "impossible" dates (fulfilled before created)
-- SELECT date_fulfilled, date_created 
-- FROM sales
-- WHERE date_fulfilled - date_created <= 5;
-- -- ✅ CORRECT LOGIC: Only fulfillment within 0 to 5 days AFTER creation
-- SELECT date_fulfilled, date_created 
-- FROM sales
-- WHERE (date_fulfilled - date_created) BETWEEN 0 AND 5;
-- -- 🔍 DATA AUDIT: How to find "Impossible" dates for cleaning
-- -- Use this to find rows where the fulfillment date is accidentally set in the past.
-- SELECT * FROM sales
-- WHERE date_fulfilled < date_created;


--- USE THIS ONLY FOR TIMESTAMPS =
-- ** WONT WORK ON OURS *******
-- =========================================================================
-- TASK: How to calculate the difference between dates correctly?
-- =========================================================================
-- Subtracting dates results in an INTEGER (number of days).
-- Watch out: If the first date is BEFORE the second, you get a negative number!

-- ❌ WRONG LOGIC: Includes "impossible" dates (fulfilled before created)
-- SELECT date_fulfilled, date_created 
-- FROM sales
-- WHERE date_fulfilled - date_created <= 5;

-- -- ✅ CORRECT LOGIC: Only fulfillment within 0 to 5 days AFTER creation
-- SELECT date_fulfilled, date_created 
-- FROM sales
-- WHERE (date_fulfilled - date_created) BETWEEN 0 AND 5;

-- -- 🔍 DATA AUDIT: How to find "Impossible" dates for cleaning
-- -- Use this to find rows where the fulfillment date is accidentally set in the past.
-- SELECT * FROM sales
-- WHERE date_fulfilled < date_created;