/* 
 📚 STAGE 42: WINDOW FUNCTIONS (Aggregation without Collapsing)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Window Function Aggregation that     Allows you to see a total or average 
                 doesn't squash.      without losing the individual row data.

 OVER()          The Global Window    Calculates the math across the ENTIRE 
                                      result set (the whole table).

 PARTITION BY    The Segmented Window Breaks the table into "mini-windows" 
                                      based on a column (like a Group By 
                                      that doesn't squash).
 =========================================================================
*/

-- =========================================================================
-- 1. THE RAW STREAM (The Individual Atoms)
-- =========================================================================
-- We see every bill and its specific tip. No math yet.
-- SELECT booking_date, amount_tipped
-- FROM bookings;


-- =========================================================================
-- 2. THE GLOBAL SNAPSHOT (The OVER Clause)
-- =========================================================================
-- 🎯 THE GOAL: See each tip, but also see the TOTAL TIPS of the entire history.
-- 💊 THE REALIZATION: 'SUM() OVER()' adds a new column with the grand total 
-- to EVERY single row. No rows are deleted or squashed.

-- SELECT 
--     booking_date, 
--     amount_tipped, 
--     SUM(amount_tipped) OVER() AS grand_total_tips
-- FROM bookings;


-- =========================================================================
-- 3. SEGMENTED REALITY (The PARTITION BY Clause)
-- =========================================================================
-- 🎯 THE GOAL: See each tip, but also see the total tips for THAT specific day.
-- 💊 THE MOFO MOVE: 'PARTITION BY booking_date' groups the math, but 
-- keeps the rows separate. It’s like having a 'Group By' result injected 
-- into your normal 'Select *'.

-- SELECT 
--     booking_date,
--     amount_tipped,
--     SUM(amount_tipped) OVER(PARTITION BY booking_date) AS daily_total_tips
-- FROM bookings;


/* 
 📚 STAGE 43: FLOW & RANKING (The Dynamic Window)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Running Total   SUM() + ORDER BY     Calculates a cumulative sum. It adds 
                                      values row-by-row as it moves down.

 RANK()          The Competitor       Assigns a number (1, 2, 3) to each row 
                                      based on a specific sort order.

 ORDER BY        The Time-Stream      Inside OVER(), this defines the "Path" 
 (in Window)                          the calculation takes.
 =========================================================================
*/

-- =========================================================================
-- 1. THE CUMULATIVE FLOW (Running Totals)
-- =========================================================================
-- 🎯 THE GOAL: See each tip, but also see the "Running Total" for that day.
-- 💊 THE MOFO MOVE: Adding 'ORDER BY' inside the partition turns the 
-- total into a "Rolling Sum." 

SELECT 
    booking_date,
    amount_tipped,
    -- We add tips row-by-row, ordered by the size of the bill.
    SUM(amount_tipped) OVER(PARTITION BY booking_date ORDER BY amount_billed) AS daily_running_total
FROM bookings;


-- =========================================================================
-- 2. THE LEADERBOARD (The RANK Function)
-- =========================================================================
-- 🎯 THE GOAL: On each day, who was the #1 tipper? Who was #2?
-- 💊 THE REALIZATION: 'RANK()' creates a competition. 
-- 'DESC' ensures the biggest number gets Rank #1.

SELECT 
    booking_date,
    amount_tipped,
    RANK() OVER(
        PARTITION BY booking_date 
        ORDER BY amount_tipped DESC
    ) AS tip_rank
FROM bookings;