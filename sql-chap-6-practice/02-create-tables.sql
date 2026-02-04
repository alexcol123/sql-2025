-- THE BLUEPRINT:
-- 1. STADIUMS: The physical anchors of the simulation.
-- 2. TEAMS: Relies on Stadiums for a home. 
-- 3. COACHES: Each team has exactly ONE head coach (1:1 Relationship).
-- 4. PLAYERS: Many players belong to ONE team (1:N Relationship).
-- 5. MATCHES: Independent events in time.
-- 6. TEAM_MATCHES: The bridge connecting Teams to Matches (M:N Relationship).
-- THE RULES OF PHYSICS (Referential Integrity):
-- - If a Stadium is deleted -> Teams at that stadium become 'Homeless' (SET NULL).
-- - If a Team is deleted -> Its Coach is fired automatically (CASCADE).
-- - If a Team is deleted -> Its Players move to the 'Free Agents' team (SET DEFAULT).
-- - If a Match is deleted -> The links in the bridge table vanish (CASCADE).
-- =========================================================================
-- STEP 1: THE CONSTRUCTION (DNA)
-- =========================================================================
-- TASK: Create the 6 tables in the correct order to avoid dependency errors.
-- 1. stadiums (id, name, capacity)
-- 2. teams (id, name, stadium_id) -> stadium_id refers to stadiums
-- 3. coaches (id, name, team_id) -> team_id UNIQUE (1:1) refers to teams
-- 4. players (id, name, team_id) -> team_id DEFAULT 1 refers to teams
-- 5. matches (id, match_date, result_score)
-- 6. team_matches (id, team_id, match_id) -> Junction for M:N
-- stadium
-- 1. STADIUMS
CREATE TABLE stadiums (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  capacity INT
);



-- 2. TEAMS
CREATE TABLE teams (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  stadium_id INT REFERENCES stadiums (id) ON DELETE
  SET NULL
);
-- 3. COACHES (The 1:1 Relationship)
CREATE TABLE coaches (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL UNIQUE, -- 💊 Now Coach Smith can only appear ONCE
  team_id INT UNIQUE REFERENCES teams (id) on DELETE CASCADE
);
-- 4. PLAYERS (The 1:N Relationship)
CREATE TABLE players (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  team_id INT DEFAULT 1 REFERENCES teams (id) ON DELETE
  SET DEFAULT
);
-- 5. MATCHES
CREATE TABLE matches (
  id SERIAL PRIMARY KEY,
  match_date DATE,
  result_score VARCHAR(50) NOT NULL
);
-- 6. TEAM_MATCHES (The M:N Junction)
CREATE TABLE teams_matches (
  id SERIAL PRIMARY KEY,
  team_id INT REFERENCES teams (id) ON DELETE CASCADE,
  match_id INT REFERENCES matches (id) ON DELETE CASCADE
);

-- team , las chivas (123) , coach, 1234
-- team , aguilas,   coach, 5621
-- team , las chivas (123), coach  1234