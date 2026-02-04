/* 
📚 STAGE 19: THE MASTER RELATIONAL DNA
=========================================================================
Relationship Type   Tables Involved          The "Red Pill" Reality
----------          -------                  ---------------------
Many-to-Many (M:N)  Projects ↔ Employees    Uses an Intermediate (Junction) 
                                             table to link two entities.

One-to-Many (1:N)   Teams → Employees        The Employee "belongs" to a Team.

One-to-One (1:1)    Employee ↔ Account      The Account is a dependent 
                                             identity of the Human.
=========================================================================
*/

-- 1. THE INDEPENDENT ENTITIES (No Foreign Keys)
-- =========================================================================

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  title VARCHAR(300) NOT NULL,
  deadline DATE
);

CREATE TABLE company_buildings (
  id SERIAL PRIMARY KEY,
  name VARCHAR(300) NOT NULL
);

-- 2. THE STRUCTURAL HIERARCHY (1:N Links)
-- =========================================================================

CREATE TABLE teams (
  id SERIAL PRIMARY KEY,
  name VARCHAR(300) NOT NULL,
  -- 💊 THE CONTINUITY RULE: If a building is demolished, the team 
  -- stays active but becomes "Homeless" (SET NULL).
  building_id INT REFERENCES company_buildings ON DELETE SET NULL
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(300) NOT NULL,
  last_name VARCHAR(300) NOT NULL,
  birthdate DATE NOT NULL,
  email VARCHAR(200) UNIQUE NOT NULL,
  -- 💊 THE RESILIENCE RULE: If a team is disbanded, the employee 
  -- moves to the "Default" Team (usually ID 1).
  team_id INT DEFAULT 1 REFERENCES teams ON DELETE SET DEFAULT
);

-- 3. THE IDENTITY LAYER (1:1 Link)
-- =========================================================================

CREATE TABLE intranet_accounts (
  id SERIAL PRIMARY KEY,
  -- 💊 THE SECURITY RULE: If the human is deleted, the access is 
  -- WIPED instantly (CASCADE).
  email VARCHAR(200) REFERENCES employees (email) ON DELETE CASCADE,
  password VARCHAR(200) NOT NULL
);

-- 4. THE NETWORK LAYER (Many-to-Many / M:N Junction)
-- =========================================================================
-- This is the "Bridge." It allows one person to work on many things,
-- and one thing to have many people.

CREATE TABLE projects_employees (
  id SERIAL PRIMARY KEY,
  -- 💊 THE CLEANUP RULE: If either the person or the project 
  -- is deleted, the "Assignment" disappears automatically.
  employee_id INT REFERENCES employees ON DELETE CASCADE,
  project_id INT REFERENCES projects ON DELETE CASCADE
);