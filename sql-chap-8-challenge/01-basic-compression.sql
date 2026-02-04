/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 1: BASIC COMPRESSION
 =========================================================================
 THE GOAL: Manifest the entire analytical truth in a single atomic query.
 
 🧠 THE STRATEGY: 
 Avoid the "Blue Pill" mistake of running 5 separate queries. We perform 
 all math in one single trip to the database engine to reduce Network 
 Latency and CPU overhead.

 💊 THE RED PILL RESULT: 
 One request in, one row out. Perfect for high-performance dashboards.
 =========================================================================
*/

SELECT 
    COUNT(*) AS total_sessions,                 -- 🛡️ THE GLOBAL CENSUS: Total rows in history.
    MAX(score) AS highest_score,                -- 🛡️ THE CEILING: The peak performance achieved.
    MIN(score) AS lowest_score,                 -- 🛡️ THE FLOOR: The absolute minimum record.
    ROUND(AVG(score), 2) AS average_score,      -- 🛡️ THE FREQUENCY: Mean score rounded for UI clarity.
    SUM(score) AS total_points                  -- 🛡️ THE TOTAL MASS: Sum of all energy (points) earned.
FROM training_logs;

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 1:
 "I utilize Consolidated Aggregations to minimize database round-trips. 
 Instead of executing multiple scalar queries, I bundle my analytic 
 functions into a single Atomic Transaction. This reduces TCP overhead 
 and ensures that the data returned to the Next.js API is pre-formatted 
 and ready for Instant Hydration in the frontend."
 =========================================================================
*/