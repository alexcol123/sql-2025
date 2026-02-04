-- =========================================================================
-- STAGE 27: THE IDEMPOTENT SYSTEM RESET
-- =========================================================================
-- 💊 THE ARCHITECT'S ORDER: 
-- We list the Bridge and Child tables first, then the Root Parents.
-- Even with CASCADE, this is the "Cleanest" way to collapse the simulation.

DROP TABLE IF EXISTS 
  projects_employees,  -- 1. The Bridge (Many-to-Many)
  intranet_accounts,   -- 2. The Dependent Identity (1:1)
  employees,           -- 3. The Central Entity
  teams,               -- 4. The Structural Unit
  company_buildings,   -- 5. The Physical Anchor
  projects             -- 6. The Independent Task
CASCADE; 

-- =========================================================================
-- 🧠 THE "RED PILL" WHY:
-- =========================================================================

-- 💊 THE IDEMPOTENT SHIELD:
-- 'IF EXISTS' ensures that if the simulation is already empty, 
-- the script doesn't throw an error. It just moves on.

-- 💊 THE CASCADE FAIL-SAFE:
-- 'CASCADE' is the nuclear option. It ensures that if we missed 
-- any hidden constraints (like an unexpected index or view), 
-- the database rips them out anyway to guarantee a 100% clean reset.

-- 💊 THE VISUAL ORDER:
-- By listing them in the REVERSE order of how they were created, 
-- you prove to any other dev reading your code that you know 
-- exactly how the Relational DNA is connected.