/* 
 📚 STAGE 24: FROM GLITCH TO ARCHITECTURE
 =========================================================================
 Phase           State                The "Red Pill" Reality
 ----------      -------              ---------------------
 The Glitch      No Integrity         Table exists but allows many coaches 
 per team and leaves orphans on delete.
 
 The Patch       ALTER TABLE          Dropping weak constraints and 
 injecting strict logic (UNIQUE + CASCADE).
 
 The X-Ray       pg_constraint        Querying the System Catalog to prove 
 the laws of physics are active.
 =========================================================================
 */
-- =========================================================================
-- STEP 1: THE GLITCH (Incorrect Initial State)
-- =========================================================================
-- This table is "Blue Pill" code. It is missing the 1:1 Enforcer (UNIQUE)
-- and the Security Handshake (ON DELETE CASCADE).
CREATE TABLE IF NOT EXISTS coaches (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL UNIQUE,
  team_id INT REFERENCES teams (id) -- ⚠️ Missing UNIQUE and CASCADE
);
-- =========================================================================
-- STEP 2: THE RED PILL INTERVENTION (Altering Reality)
-- =========================================================================
-- We don't delete the table; we evolve it.
ALTER TABLE coaches -- 1. Remove the old, weak tether if it exists
  DROP CONSTRAINT IF EXISTS coaches_team_id_fkey,
  -- 2. Inject the Red Pill Tether (Foreign Key with CASCADE)
ADD CONSTRAINT coaches_team_id_fkey FOREIGN KEY (team_id) REFERENCES teams(id) ON DELETE CASCADE,
  -- 3. Inject the 1:1 Enforcer (Unique Constraint)
ADD CONSTRAINT coaches_team_id_unique UNIQUE (team_id);
-- =========================================================================
-- STEP 3: THE TARGET BLUEPRINT (Current Reality)
-- =========================================================================
-- After the ALTER commands, the database engine now treats the table 
-- as if it were created with this logic:
/*
 CREATE TABLE coaches (
 id SERIAL PRIMARY KEY,
 name VARCHAR(200) NOT NULL UNIQUE,
 team_id INT UNIQUE REFERENCES teams (id) ON DELETE CASCADE
 );
 */
-- =========================================================================
-- STEP 4: THE X-RAY VERIFICATION (System Introspection)
-- =========================================================================
-- Never trust your notes; trust the Engine. Run this to see the 
-- "Green Rain" (active constraints) inside the Postgres brain.
SELECT conname AS constraint_name,
  pg_get_constraintdef(oid) AS constraint_definition
FROM pg_constraint
WHERE conrelid = 'coaches'::regclass;