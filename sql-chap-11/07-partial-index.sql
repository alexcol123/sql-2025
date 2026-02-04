/* 
 📚 STAGE 60: PARTIAL INDEXING
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Partial Index   A map for a subset   Only indexes rows that match a specific 
                 of the table.        WHERE clause. 

 Index Bloat     The Enemy            Full indexes on massive tables take 
                                      up huge disk space and RAM.

 Write Efficiency The Speed           The DB doesn't have to update the map 
                                      unless the new row enters the "Zone."
 =========================================================================
*/

-- =========================================================================
-- 1. THE SNIPER STRIKE (Partial Index)
-- =========================================================================
-- 🎯 THE GOAL: We only care about high-earners (> 12,000).
-- 💊 THE MOVE: Don't waste disk space indexing the low-earners.

CREATE INDEX idx_users_high_salary 
ON users (salary)
WHERE salary > 12000;


-- =========================================================================
-- 🧠 THE "RED PILL" WHY: WHY PARTIAL OVER FULL?
-- =========================================================================

-- 💊 THE STORAGE PILL:
-- If 90% of your users earn less than 12,000, a standard index would 
-- be 10x larger than it needs to be. A Partial Index keeps the 
-- "Memory Footprint" of the simulation tiny and fast.

-- 💊 THE WRITE SPEED PILL:
-- Every time you add a "Blue Pill" user (salary < 12k), Postgres 
-- ignores the index entirely. It doesn't have to write to the map. 
-- This keeps your INSERT speed at maximum velocity.

-- 💊 THE USE CASE: ACTIVE VS. ARCHIVED
-- In a real app, you often search for 'Active' items.
-- CREATE INDEX idx_active_orders ON orders (id) WHERE status = 'ACTIVE';
-- This index is small, fast, and ignores the millions of old 'CLOSED' orders.


-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
-- =========================================================================
-- "I utilize **Partial Indexing** to minimize index bloat and optimize 
-- write throughput. By applying a predicate filter to the index 
-- definition—such as targeting only high-value transactions or active 
-- records—I reduce the pressure on the **Buffer Cache** and ensure that 
-- the PostgreSQL engine maintains O(log N) search speed with the 
-- smallest possible disk footprint."
-- =========================================================================