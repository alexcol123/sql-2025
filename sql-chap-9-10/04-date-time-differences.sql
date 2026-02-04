/* 
 📚 STAGE 48: TIME DIFFERENTIALS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 INTERVAL        The Human View       The result of subtracting two timestamps. 
                                      Looks like '2 days 04:30:00'.

 EPOCH           The Machine View     The total number of seconds in a 
                                      duration. The absolute unit of time.

 NOW()           The Current Pulse    The exact timestamp of the current 
                                      heartbeat of the transaction.
 =========================================================================
*/

-- =========================================================================
-- 1. BASIC INTERVAL MATH (Human-Readable)
-- =========================================================================
-- 🎯 THE STAY DURATION: Returns an 'INTERVAL' type.
SELECT last_checkout - last_checkin FROM memberships;

-- 🎯 SUBSCRIPTION LENGTH: Works on DATE types too.
SELECT membership_end - membership_start FROM memberships;


-- =========================================================================
-- 2. THE MACHINE CONVERSION (The Epoch Move)
-- =========================================================================
-- 💊 RED PILL: You cannot perform math (like division) on an INTERVAL. 
-- You must first "unplug" the seconds using EPOCH.

-- 🎯 TOTAL SECONDS
SELECT EXTRACT(EPOCH FROM (last_checkout - last_checkin)) AS total_seconds 
FROM memberships;

-- 🎯 TOTAL HOURS (Total Seconds / 3600)
SELECT EXTRACT(EPOCH FROM (last_checkout - last_checkin)) / 3600 AS total_hours 
FROM memberships;


-- =========================================================================
-- 3. RELATIVE TIME (Calculating Age of Membership)
-- =========================================================================
-- 🎯 THE "SINCE BIRTH" TRACE: 
-- Answers: "How long has this member existed in our simulation relative to NOW?"
SELECT (NOW() - membership_start) AS membership_duration
FROM memberships;


-- =========================================================================
-- 4. THE SURGICAL DAY COUNT (Casting Move)
-- =========================================================================
-- 💊 MOFO MOVE: If you only care about full days, cast to DATE first.
-- This ignores the hours/minutes and gives you a clean integer.
SELECT (last_checkout::DATE - last_checkin::DATE) AS days_difference
FROM memberships;