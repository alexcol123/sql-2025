/* 
 📚 STAGE 39: THE DUAL FIREWALLS (WHERE vs. HAVING)
 =========================================================================
 In the Matrix, you have two different bouncers at the door. 
 One checks the Individuals (Rows) before they enter the room, 
 and the other checks the Groups (Buckets) after the room is full.

 Bouncer         Keyword      Timing                  Target
 ----------      -------      ------                  ------
 The Row Guard   WHERE        BEFORE Grouping         Individual atoms (rows).
 
 The Group Guard HAVING       AFTER Grouping          The math results (Buckets).
 =========================================================================
*/

-- =========================================================================
-- 1. THE ROW GUARD (WHERE)
-- =========================================================================
-- 🎯 THE GOAL: Count how many "High-Value Bills" happened each day.
-- 💊 THE REALIZATION: This ignores every bill under $30. 
-- They never even make it to the "Aggregation" phase.

SELECT booking_date, COUNT(id)
FROM bookings 
WHERE amount_billed > 30 -- 🛡️ Firewall 1: Filters individual rows
GROUP BY booking_date;


-- =========================================================================
-- 2. THE GROUP GUARD (HAVING)
-- =========================================================================
-- 🎯 THE GOAL: Find only the "High-Revenue Days" (Total daily sales > $30).
-- 💊 THE REALIZATION: This looks at ALL bills, sums them up, and THEN 
-- hides the days that didn't meet the target.

SELECT booking_date, COUNT(id)
FROM bookings 
GROUP BY booking_date
HAVING SUM(amount_billed) > 30; -- 🛡️ Firewall 2: Filters the calculated buckets


/*
 🧠 THE "RED PILL" BREAKDOWN: WHEN TO USE WHICH?
 -------------------------------------------------------------------------
 💊 USE 'WHERE' (The Row Guard) WHEN:
    - You want to exclude data BEFORE the math starts.
    - Example: "Only show me sales made by Admin users."
    - PERFORMANCE: Always use WHERE if possible. It makes the "buckets" 
      smaller, which saves CPU power and memory.

 💊 USE 'HAVING' (The Group Guard) WHEN:
    - You want to filter based on a calculation (SUM, AVG, COUNT).
    - Example: "Only show me shops that have more than 50 orders."
    - THE GLITCH: You cannot use 'WHERE COUNT(id) > 50' because the 
      database hasn't counted them yet when the WHERE clause runs!

 📜 THE SQL ORDER OF OPERATIONS (The Logic Chain)
 -------------------------------------------------------------------------
 Postgres executes your query in this exact sequence. 
 If you understand this, you are the Architect:

 1. FROM / JOIN : Manifest the tables.
 2. WHERE       : Filter the raw rows (The Row Guard).
 3. GROUP BY    : Squash the survivors into buckets.
 4. HAVING      : Filter the buckets based on math (The Group Guard).
 5. SELECT      : Manifest the final columns.
 6. ORDER BY    : Sort the final result.
 =========================================================================
*/

/* 
 📚 STAGE 40: THE DOUBLE-LAYER FILTER
 =========================================================================
 Step 1: WHERE  => Filters the atoms (Raw Rows) BEFORE the math happens.
 Step 2: HAVING => Filters the buckets (Aggregates) AFTER the math is done.
 =========================================================================
*/

-- 🎯 THE GOAL: 
-- Find all DAYS where "Big Spenders" (bills > $20) generated 
-- a combined daily revenue of more than $100.

SELECT 
    booking_date, 
    SUM(amount_billed) AS total_revenue
FROM bookings
WHERE amount_billed > 20     -- 🛡️ GUARD 1: Ignore small bills (WHERE)
GROUP BY booking_date        -- 📦 BUCKETING: Group by the day
HAVING SUM(amount_billed) > 100 -- 🛡️ GUARD 2: Only show high-revenue days (HAVING)
ORDER BY total_revenue DESC;