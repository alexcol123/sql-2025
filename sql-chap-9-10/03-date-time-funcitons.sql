/* 
 📚 STAGE 47: DISSECTING THE TIME-STREAM (MASTER CONSTRUCT)
 =========================================================================
 Function        Role                 The "Red Pill" Reality
 ----------      -------              ---------------------
 EXTRACT(part)   The Prism            Breaks a single timestamp into its 
                                      numerical components (Year, Month, Day).
 
 DOW             Day of Week          0 (Sunday) to 6 (Saturday). The old 
                                      simulation standard.
 
 ISODOW          ISO Day of Week      1 (Monday) to 7 (Sunday). The 
                                      professional business standard.
 
 TO_CHAR(ts, fmt) The Translator      Turns a dry timestamp into a human-readable 
                                      string (e.g., 'Monday, Jan 2024').

 :: (Cast)       The Identity Shift   The double-colon allows you to force one 
                                      type into another (e.g. Timestamp -> Date).
 =========================================================================
 */

-- =========================================================================
-- 1. ANALYZING THE PATTERN (Component Extraction)
-- =========================================================================

-- 🎯 MULTI-DIMENSIONAL AUDIT: Pulling specific integers from time
-- SELECT 
--     EXTRACT(MONTH FROM last_checkin)  AS checkin_month,
--     EXTRACT(DAY FROM last_checkin)    AS checkin_day,
--     EXTRACT(MINUTE FROM last_checkin) AS checkin_minute,
--     last_checkin
-- FROM memberships;

-- 🎯 THE ISO STANDARD (ISODOW): 
-- 💊 RED PILL: Use ISODOW if you want Monday to be #1. 
-- Essential for "Work Week" vs "Weekend" logic (WHERE iso_day < 6).
-- SELECT EXTRACT(ISODOW FROM last_checkin) AS iso_weekday, last_checkin 
-- FROM memberships;


-- =========================================================================
-- 2. THE IDENTITY SHIFT (Surgical Type Casting)
-- =========================================================================
-- 🎯 THE GOAL: Separate the "Day" from the "Clock" instantly.
-- 💊 MOFO MOVE: Instead of using EXTRACT multiple times, just cast the type.
-- This is the fastest way to prepare data for a daily/hourly GROUP BY.

-- SELECT 
--     last_checkin::Timestamp::DATE AS day_only,  -- Removes the time
--     last_checkin::Timestamp::TIME AS time_only  -- Removes the date
-- FROM memberships;


-- =========================================================================
-- 3. THE TIME LORD'S INTELLIGENCE (Business Insights)
-- =========================================================================

-- 🎯 PEAK HOUR SCAN: Decide when to scale your servers or staff.
-- SELECT EXTRACT(HOUR FROM last_checkin) AS peak_hour, COUNT(*)
-- FROM memberships 
-- GROUP BY peak_hour 
-- ORDER BY peak_hour ASC;

-- -- 🎯 THE WEEKEND DETECTOR: Finding Saturday (6) check-ins.
-- SELECT first_name, last_checkin
-- FROM memberships
-- WHERE EXTRACT(DOW FROM last_checkin) = 6;


-- -- =========================================================================
-- -- 4. BEYOND NUMBERS: HUMAN READABLE (TO_CHAR)
-- -- =========================================================================
-- -- 🎯 THE UI PRE-FORMATTER: 
-- -- 💊 MOFO MOVE: Format the date in SQL to avoid using 'date-fns' or 
-- -- 'moment.js' in React. The data arrives ready for the screen.

-- SELECT 
--     first_name, 
--     TO_CHAR(last_checkin, 'Day, DD Month YYYY') AS formatted_arrival
-- FROM memberships;
-- Result: "Monday, 20 January 2024"


-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP:
-- =========================================================================
-- "I utilize Server-Side Temporal Extraction and Type Casting to 
-- generate behavioral insights. By offloading date manipulation—like 
-- casting Timestamps to simple DATE types or identifying ISO weekdays—
-- to the Postgres engine, I eliminate the need for heavy date-parsing 
-- libraries in the frontend. This reduces the Hydration Tax and ensures 
-- the Source of Truth remains the final arbiter of time-based logic."
-- =========================================================================


-- =========================================================================
-- THE UI PRE-FORMATTER: POPULAR REAL-WORLD FORMATS
-- =========================================================================

-- 🎯 THE ISO 8601 (Standard Machine Reality)
-- Result: "2026-01-20"
SELECT TO_CHAR(last_checkin, 'YYYY-MM-DD') AS iso_date FROM memberships;

-- 🎯 THE US STANDARD (The "Blue Pill" American Way)
-- Result: "01/20/2026"
SELECT TO_CHAR(last_checkin, 'MM/DD/YYYY') AS us_date FROM memberships;

-- 🎯 THE INTERNATIONAL STANDARD (European Way)
-- Result: "20/01/2026"
SELECT TO_CHAR(last_checkin, 'DD/MM/YYYY') AS international_date FROM memberships;

-- 🎯 THE HUMAN SHORT-HAND
-- Result: "Jan 20, 26"
SELECT TO_CHAR(last_checkin, 'Mon DD, YY') AS short_human FROM memberships;

-- 🎯 THE CLOCK: 12-HOUR WITH AM/PM
-- Result: "03:01 PM"
SELECT TO_CHAR(last_checkin, 'HH12:MI AM') AS clock_12h FROM memberships;

-- 🎯 THE CLOCK: 24-HOUR (Military/Machine Reality)
-- Result: "15:01:45"
SELECT TO_CHAR(last_checkin, 'HH24:MI:SS') AS clock_24h FROM memberships;

-- 🎯 THE "PRETTY" HEADER (Full Text)
-- Result: "Tuesday, January 20th"
-- 💊 RED PILL: 'th' adds the ordinal suffix (st, nd, rd, th) automatically!
SELECT TO_CHAR(last_checkin, 'Day, Month DDth') AS pretty_date FROM memberships;