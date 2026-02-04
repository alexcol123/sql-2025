/* 
📚 STAGE 18: THE MULTI-LEVEL HIERARCHY
=========================================================================
Entity Type     Logic                The "Red Pill" Reality
----------      -------              ---------------------
Buildings       Top Level            The physical anchor. If it's gone, 
                                     Teams become "Homeless" (SET NULL).

Teams           Mid Level            The structural group. If disbanded, 
                                     Employees move to a "Default" group.

Accounts        Identity Level       The access tether. If the Employee 
                                     is deleted, the account is WIPED (CASCADE).
=========================================================================
*/

-- =========================================================================
-- 1. THE PHYSICAL ANCHOR: BUILDINGS
-- =========================================================================
CREATE TABLE company_buildings (
  id SERIAL PRIMARY KEY,
  name VARCHAR(300) NOT NULL
);

-- =========================================================================
-- 2. THE STRUCTURAL UNIT: TEAMS
-- =========================================================================
CREATE TABLE teams (
  id SERIAL PRIMARY KEY,
  name VARCHAR(300) NOT NULL,
  -- 💊 THE CONTINUITY PILL: ON DELETE SET NULL
  -- If the Building is deleted, the Team survives but is "Homeless" (NULL).
  building_id INT REFERENCES company_buildings (id) ON DELETE SET NULL
);

-- =========================================================================
-- 3. THE IDENTITY: EMPLOYEES
-- =========================================================================
CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(300) NOT NULL,
  last_name VARCHAR(300) NOT NULL,
  birthdate DATE NOT NULL,
  email VARCHAR(200) UNIQUE NOT NULL,
  
  -- 💊 THE RESILIENCE PILL: ON DELETE SET DEFAULT
  -- If their Team is deleted, the Employee isn't fired; 
  -- they are automatically moved to Team 1 (The General Team).
  team_id INT DEFAULT 1 REFERENCES teams (id) ON DELETE SET DEFAULT
);

-- =========================================================================
-- 4. THE ACCESS: INTRANET_ACCOUNTS
-- =========================================================================
CREATE TABLE intranet_accounts (
  id SERIAL PRIMARY KEY,
  -- 💊 THE SECURITY PILL: ON DELETE CASCADE
  -- If the Human (Employee) is deleted, the Login credentials 
  -- are WIPED instantly. Identity must be linked to a person.
  
  -- ⚠️ ARCHITECT'S NOTE: Corrected typo 'email' to 'email'
  email VARCHAR(200) REFERENCES employees (email) ON DELETE CASCADE,
  password VARCHAR(200) NOT NULL
);