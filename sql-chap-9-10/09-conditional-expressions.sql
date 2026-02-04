/* 
 📚 STAGE 54: CONDITIONAL MANIFESTATION (CASE)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 CASE            The Logic Switch     Allows the database to interpret data 
 and return labels instead of raw values.
 
 Precedence      The Waterfall Law    Postgres stops at the FIRST true match. 
 Always list specific/high values first.
 
 DOW Mapping     Day of Week          0 = Sunday, 1 = Monday ... 6 = Saturday.
 =========================================================================
 */
-- =========================================================================
-- 1. THE LAW OF PRECEDENCE (The Waterfall Glitch)
-- =========================================================================
-- ❌ THE BLUE PILL TRAP (Incorrect Order):
-- If 'amount' is 40, it hits the first rule (> 15) and says 'Normal'. 
-- It never reaches the 'Good' rule. The simulation is inaccurate.
/*
 SELECT amount_billed,
 CASE
 WHEN amount_billed > 15 THEN 'Normal day'
 WHEN amount_billed > 30 THEN 'Good day'
 ELSE 'Bad day'
 END
 FROM orders;
 */
-- ✅ THE RED PILL REALITY (Specific to General):
-- By putting the biggest requirement first, we ensure '40' is caught 
-- by the 'Good' rule.
-- SELECT amount_billed,
--   CASE
--     WHEN amount_billed > 30 THEN 'Good day'
--     WHEN amount_billed > 15 THEN 'Normal day'
--     ELSE 'Bad day'
--   END
-- FROM orders;
-- ✅ THE ALTERNATIVE (Using Explicit Ranges):
-- Using AND ensures that the 'Normal' bucket is physically restricted.
-- SELECT amount_billed,
--   CASE
--     WHEN amount_billed > 15 AND amount_billed <= 30 THEN 'Normal day'
--     WHEN amount_billed > 30 THEN 'Good day'
--     ELSE 'Bad day'
--   END
-- FROM orders;
-- =========================================================================
-- 2. THE TEMPORAL TRANSLATOR (DOW Logic)
-- =========================================================================
-- 🎯 THE GOAL: Convert machine numbers (0-6) into human labels.
-- 💊 RED PILL: Sunday is 0, Monday is 1.
-- SELECT last_checkin,
--   CASE
--     WHEN EXTRACT(DOW FROM last_checkin) = 0 THEN 'Sunday'
--     WHEN EXTRACT(DOW FROM last_checkin) = 1 THEN 'Monday'
--     WHEN EXTRACT(DOW FROM last_checkin) = 6 THEN 'Saturday'
--     ELSE 'Weekday'
--   END AS day_identity
-- FROM memberships;
-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
-- =========================================================================
-- "I utilize Conditional Projections via SQL CASE statements to handle 
-- business logic at the database layer. By enforcing a strict Order of 
-- Precedence and offloading data categorization—such as temporal labeling 
-- or revenue tiering—to the engine, I minimize the Hydration Tax and 
-- ensure the Next.js API delivers UI-Ready Data that is mathematically 
-- consistent across the entire simulation."
-- =========================================================================
WITH temporal_data AS (
  SELECT last_checkin,
    EXTRACT(
      DOW
      FROM last_checkin
    ) as day_num
  FROM memberships
)
SELECT last_checkin,
  CASE
    WHEN day_num = 0 THEN 'Sunday'
    WHEN day_num = 1 THEN 'Monday'
    ELSE 'Other'
  END
FROM temporal_data;