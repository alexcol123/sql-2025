/* 
 📚 STAGE 37: THE CROSS-TABLE CALCULATOR
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Filtered Math   WHERE before AVG     Filters the rows FIRST, then calculates 
                                      the math. The math only sees the survivors.

 Relational PK   MAX(a) + MAX(b)      Calculates extremes across different 
                                      realities (tables) in a single trip.

 Multi-Join Filter  Trace & Calculate   The bouncer (WHERE) checks multiple 
                                        tables before the engine does the math.
 =========================================================================
*/

-- =========================================================================
-- 1. THE CONDITIONAL AVERAGE (Surgical Targeting)
-- =========================================================================
-- Answers: "What is the average tip for our 'High Value' bookings?"
-- 💊 THE RULE: The WHERE clause executes BEFORE the AVG.
SELECT ROUND(AVG(amount_tipped), 2) AS average_tip_precision 
FROM bookings
WHERE amount_billed > 20 AND num_guests > 2;


-- =========================================================================
-- 2. CROSS-REALITY BOUNDARIES (The Triple Join Handshake)
-- =========================================================================
-- 🎯 THE GOAL: Find the biggest group and the biggest table 
-- used for a specific payment type at small tables.

SELECT 
    MAX(b.num_guests) AS Max_guests, 
    MAX(t.num_seats) AS Max_seats
FROM bookings AS b
INNER JOIN tables AS t          ON b.table_id = t.id
INNER JOIN payment_methods AS p ON b.payment_id = p.id
WHERE t.num_seats < 5 AND p.name = 'Cash'; -- 💊 Note: Logic fixed to 'Cash' as example