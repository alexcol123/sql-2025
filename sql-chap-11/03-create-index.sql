/* 
 📚 STAGE 57.5: INLINE vs. DECOUPLED INDEXING
 =========================================================================
 Engine          Syntax Logic            The "Red Pill" Reality
 ----------      -------                 ---------------------
 MySQL           Inline Definition       Allows 'INDEX name (col)' inside 
                                         the CREATE TABLE block.
 
 PostgreSQL      Decoupled Definition    Requires a separate 'CREATE INDEX' 
                                         command for standard B-Tree indexes.

 Implicit        Auto-Indexing           Both engines automatically create 
                                         indexes for PRIMARY KEY and UNIQUE 
                                         constraints.
 =========================================================================
*/

-- =========================================================================
-- 1. THE SYNTAX GLITCH (MySQL Only)
-- =========================================================================
-- ❌ THE MYSQL WAY (Will crash in Postgres)
/*
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    salary INT,
    INDEX idx_salary (salary) -- 🤖 Agent Smith: "Syntax Error in Postgres"
);
*/

-- =========================================================================
-- 2. THE ARCHITECT'S CONSTRUCT (Postgres Standard)
-- =========================================================================

-- Step A: Manifest the Data Structure
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    salary INT
);

-- Step B: Manifest the Performance Map (Decoupled)
-- 💊 MOFO MOVE: Use the 'idx_table_column' naming convention.
CREATE INDEX idx_users_salary ON users(salary);


-- =========================================================================
-- 3. DESTROYING THE MAP (Cleanup)
-- =========================================================================
-- 🎯 THE GOAL: Remove an index to reclaim write-speed energy.
-- 💊 IDEMPOTENT MOVE: Use 'IF EXISTS' to prevent script crashes.

DROP INDEX IF EXISTS idx_users_salary;


-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
-- =========================================================================
-- "I maintain a strict Decoupled Indexing Strategy in my PostgreSQL 
-- schemas. Unlike the inline approach used in other engines, I utilize 
-- standalone CREATE INDEX operations. This allows me to leverage 
-- CONCURRENT indexing to optimize performance on production datasets 
-- without incurring table-lock downtime, ensuring that the simulation's 
-- Availability remains uncompromised during optimization cycles."
-- =========================================================================