/* 
 📚 STAGE 56: ANALYZING THE EXECUTION PLAN
 =========================================================================
 Keyword         Role                 The "Red Pill" Reality
 ----------      -------              ---------------------
 EXPLAIN         The Blueprint        The Oracle's vision. It shows what the 
                                      DB *thinks* will happen without 
                                      actually running the query.

 EXPLAIN ANALYZE The Reality          The Battle Report. It physically 
                                      RUNS the query and records exactly 
                                      how many milliseconds every step took.

 Cost            Mental Effort        The engine's mathematical guess of 
                                      the work required (CPU/Disk).

 Actual Time     Physical Time        The real-world clock time (in ms) 
                                      the query spent in the CPU.
 =========================================================================
*/

-- =========================================================================
-- 1. THE BLUEPRINT (EXPLAIN)
-- =========================================================================
-- 🎯 THE GOAL: See the plan without affecting the simulation.
-- 💊 RED PILL: Use this for massive queries that might take 10 minutes 
-- to run. You get the "Cost" instantly without waiting.

EXPLAIN
SELECT *
FROM users
WHERE salary > 12000;


-- =========================================================================
-- 2. THE PHYSICAL REALITY (EXPLAIN ANALYZE)
-- =========================================================================
-- 🎯 THE GOAL: Get the "Source Code" of the performance.
-- 💊 MOFO MOVE: This is the ONLY way to know if your Indexes are working.
-- ⚠️ WARNING: This physically executes the code. 

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE salary > 12000;

-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
-- =========================================================================
-- "I utilize **Query Plan Analysis** to identify and neutralize 
-- performance bottlenecks. Instead of guessing, I use `EXPLAIN ANALYZE` 
-- to audit the **Execution Plan**, identifying costly **Sequential Scans** 
-- and transforming them into surgical **Index Scans**. This data-driven 
-- approach allows me to guarantee sub-millisecond latency for critical 
-- Next.js API endpoints, even as the dataset scales to millions of records."
-- =========================================================================