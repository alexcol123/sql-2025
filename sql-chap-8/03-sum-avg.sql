/* 
 📚 STAGE 36: THE CALCULATORS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 SUM(col)        The Total Mass       Adds every value in the column. 
                                      The primary tool for Revenue reports.

 AVG(col)        The Mean             Calculates the average. 
                                      ⚠️ WARNING: Ignores NULLs (The "Bias Glitch").

 ROUND(val, n)   Precision Control    Trims the "Green Rain" decimals to a 
                                      human-readable format.
 =========================================================================
*/

-- =========================================================================
-- 1. TOTAL REVENUE (The Big Picture)
-- =========================================================================
-- Answers: "How much money has flowed through the simulation in total?"
SELECT SUM(amount_billed) AS bill_total FROM bookings;


-- =========================================================================
-- 2. AVERAGE TRANSACTION VALUE (The Frequency)
-- =========================================================================
-- Answers: "What is the average spend per customer?"
SELECT AVG(amount_billed) AS average_bill FROM bookings;


-- =========================================================================
-- 3. THE PRECISION SHIELD (Rounding for the UI)
-- =========================================================================

-- 🎯 NEAREST WHOLE NUMBER
SELECT ROUND(AVG(amount_billed)) AS average_bill FROM bookings;

-- 🎯 CURRENCY STANDARD (2 Decimal Places)
-- 💊 MOFO MOVE: Always use 2 places for money to avoid "Cent Drift."
SELECT ROUND(AVG(amount_billed), 2) AS average_bill FROM bookings;

-- 🎯 ANALYTIIC DEPTH (4 Decimal Places)
-- Used for high-precision statistics or interest rates.
SELECT ROUND(AVG(amount_tipped), 4) AS average_tip_precision FROM bookings;