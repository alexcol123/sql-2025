/* 
 📚 STAGE 38: ORGANIZING THE MATRIX (GROUP BY)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 GROUP BY        The Bucket           Tells the engine to squash all rows that 
                                      share the same 'Dimension' into one row.

 Multi-Grouping  Nested Buckets       Groups by Column A, then sub-groups 
                                      by Column B (e.g., Payment -> Date).

 Dimensions      Labels               The columns you GROUP BY (Names, Dates).

 Measures        Calculations         The columns you wrap in SUM/AVG/COUNT.
 =========================================================================
*/

-- =========================================================================
-- 1. BASIC COMPRESSION (Single Dimension)
-- =========================================================================
-- Answers: "What is the total guest count for every day in the system?"
SELECT booking_date, SUM(num_guests)
FROM bookings
GROUP BY booking_date;


-- =========================================================================
-- 2. RELATIONAL GROUPING (The Join Bucket)
-- =========================================================================
-- Answers: "How many guests are associated with each payment method?"
-- 💊 THE REALIZATION: We link the Label (p.name) to the Math (SUM).
SELECT p.name, SUM(num_guests) 
FROM payment_methods AS p
JOIN bookings AS b ON p.id = b.payment_id
GROUP BY p.name;


-- =========================================================================
-- 3. MULTI-DIMENSIONAL GROUPING (The Deep Trace)
-- =========================================================================
-- Answers: "For every specific day, how many people used Cash vs. Credit?"
SELECT p.name, b.booking_date, SUM(num_guests) 
FROM payment_methods AS p
JOIN bookings AS b ON p.id = b.payment_id
GROUP BY p.name, b.booking_date;


-- =========================================================================
-- 4. THE ARCHITECT'S CORRECTION (The Logic Firewall)
-- =========================================================================
-- 🎯 THE GOAL: High-performance daily tip analytics.
-- 💊 THE FIX: We group ONLY by the Dimensions (Name, Date). 
-- We calculate the average on the Measure (Amount Tipped).
-- We then Sort the timeline using ORDER BY.

SELECT 
    p.name AS payment_type, 
    b.booking_date,
    SUM(b.num_guests) AS total_guests, 
    ROUND(AVG(b.amount_tipped), 2) AS average_tip
FROM payment_methods AS p
JOIN bookings AS b ON p.id = b.payment_id
GROUP BY p.name, b.booking_date
ORDER BY b.booking_date DESC;

-- 🧠 WHY THIS IS THE RED PILL:
-- Every column in the SELECT must either be a Bucket (GROUP BY) 
-- or a Function (SUM/AVG). If you add 'amount_tipped' to the 
-- GROUP BY, you break the math by creating too many buckets.