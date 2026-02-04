/* 
 📚 STAGE 49: TEMPORAL PROJECTION (INTERVAL MATH)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 + INT           Day Shifting         Adding a whole number to a DATE 
                                      automatically shifts reality by X days.
 
 INTERVAL        The Time Capsule     A specific duration (Years, Months, 
                                      Hours) that Postgres understands 
                                      semantically (handles leap years/months).
 
 ::DATE          The Filter           Strips away the time "noise" to return 
                                      to a clean calendar-day identity.

 💡 PORTFOLIO "MOFO" TIP:
 "I treat time as a Relational Coordinate. Instead of relying on 
 client-side state or expensive application-layer date parsing, I utilize 
 Postgres Temporal Arithmetic. By using INTERVAL projections and AGE 
 extractions at the engine level, I ensure that high-stakes logic—like 
 auction expiration in 'The Iron Bid' or billing cycles—remains Atomic 
 and synchronized with the database's internal heartbeat."
 =========================================================================
 */

-- =========================================================================
-- 1. THE SHORTHAND (Day-based shifts)
-- =========================================================================
-- 🎯 THE "NEXT WEEK" TRACE: Simple integer addition defaults to DAYS.
-- Use this for simple "Due in 7 days" logic.
SELECT 
    membership_start + 7 AS membership_plus_1_week,
    membership_start
FROM memberships;


-- =========================================================================
-- 2. THE SEMANTIC PROJECTION (Complex Intervals)
-- =========================================================================
-- 💊 RED PILL: Don't use '+ 180' for 6 months. Use INTERVAL. 
-- The engine automatically handles months with 28, 30, or 31 days.

-- 🎯 THE RENEWAL TARGET (6 Months)
SELECT (membership_start + INTERVAL '6 MONTHS') AS plus_6_months
FROM memberships;

-- 🎯 THE LONG-TERM VISION (10 Years)
SELECT (membership_start + INTERVAL '10 YEARS') AS Plus_10_years
FROM memberships;


-- =========================================================================
-- 3. THE CLEAN MANIFEST (Casting to Date)
-- =========================================================================
-- 💊 MOFO MOVE: Adding an INTERVAL often turns a DATE into a TIMESTAMP 
-- (adding 00:00:00). We cast back to ::DATE to keep the UI clean.

-- 🎯 SURGICAL PROJECTION
SELECT 
    (membership_start + INTERVAL '6 MONTHS')::DATE AS clean_renewal_date,
    membership_start
FROM memberships;