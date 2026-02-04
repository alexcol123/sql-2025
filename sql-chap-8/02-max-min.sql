/* 
 📚 STAGE 35: THE MIN & MAX COMMANDS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 MAX(col)        The Ceiling          Finds the highest numeric value or 
                                      the alphabetically 'last' string (Z).

 MIN(col)        The Floor            Finds the lowest numeric value or 
                                      the alphabetically 'first' string (A).

 DataType Range  Universal Logic      These work on numbers, text, and dates 
                                      (Earliest vs. Latest).
 =========================================================================
*/

-- =========================================================================
-- 1. ANALYZING NUMERIC CAPACITY
-- =========================================================================

-- 🎯 THE CAPACITY CEILING
-- Answers: "What is the largest table size we have in the restaurant?"
--SELECT MAX(num_seats) AS Max_seats FROM tables;

-- 🎯 THE CAPACITY FLOOR
-- Answers: "What is the smallest table we can offer?"
--SELECT MIN(num_seats) AS Min_seats FROM tables;


-- =========================================================================
-- 2. FINANCIAL BOUNDARIES (Multi-Column Aggregation)
-- =========================================================================
-- 💊 MOFO MOVE: You can find multiple extremes in a single atomic query.
-- Answers: "What was our highest bill and our biggest tip ever?"
-- SELECT 
--     MAX(amount_billed) AS max_billed, 
--     MAX(amount_tipped) AS max_tip 
-- FROM bookings;


-- =========================================================================
-- 3. ALPHABETICAL BOUNDARIES (Text Logic)
-- =========================================================================
-- 💊 RED PILL: When applied to VARCHAR/TEXT, MIN is 'A' and MAX is 'Z'.
-- Answers: "Alphabetically, which categories start first and last?"
SELECT 
    MIN(category) AS min_category, 
    MAX(category) AS max_category 
FROM tables;