-- =========================================================================
-- TASK 1: The Subquery (A Query inside a Query)
-- =========================================================================
-- Here, we create a "temporary table" in memory called 'base_result'.
-- Once this query finishes, 'base_result' is forgotten.
-- Note: You MUST give the subquery an ALIAS (AS base_result).
SELECT customer_name,
  product_name
FROM (
    SELECT *
    FROM sales
    WHERE volume > 1000
  ) AS base_result;
-- =========================================================================
-- TASK 2: Creating a VIEW (The Permanent Shortcut)
-- =========================================================================
-- A View is like a "Virtual Table." 
-- It does NOT store a second copy of your data. 
-- Instead, it saves the SQL logic so you don't have to type it again.
CREATE VIEW base_result AS
SELECT *
FROM sales
WHERE volume > 1000;
-- =========================================================================
-- TASK 3: Querying the VIEW
-- =========================================================================
-- Now you can treat 'base_result' exactly like a real table!
-- This is much cleaner than writing out the full WHERE clause every time.
SELECT customer_name,
  product_name
FROM base_result;