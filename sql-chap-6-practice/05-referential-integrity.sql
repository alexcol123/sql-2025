-- -- =========================================================================
-- -- MISSION: Test Referential Integrity survival rules.
-- -- =========================================================================

-- -- 🎯 TEST 1: THE HOMELESS TEST (SET NULL)
-- -- Action: Delete 'Old Trafford' (ID 1).
-- DELETE FROM stadiums WHERE id = 1;

-- -- 🛡️ OBSERVATION 1: 
-- -- Manchester United survived. Their 'stadium_id' automatically became NULL.
-- -- The Team exists, but the physical location is gone. 
-- -- [RESULT: SUCCESS]


-- -- 🎯 TEST 2: THE FIRE TEST (CASCADE + SET DEFAULT)
-- -- Action: Delete 'FC Barcelona' (ID 3).

-- -- ⚠️ THE GLITCH ENCOUNTERED: 
-- -- Initially, the delete failed because the bouncer (RESTRICT) was active.
-- -- As the Architect, I had to RE-CODE the laws of the simulation:

-- /* 
-- ALTER TABLE coaches DROP CONSTRAINT coaches_team_id_fkey;
-- ALTER TABLE coaches ADD CONSTRAINT coaches_team_id_fkey 
-- FOREIGN KEY (team_id) REFERENCES teams(id) ON DELETE CASCADE;

-- ALTER TABLE teams_matches DROP CONSTRAINT teams_matches_team_id_fkey;
-- ALTER TABLE teams_matches ADD CONSTRAINT teams_matches_team_id_fkey 
-- FOREIGN KEY (team_id) REFERENCES teams(id) ON DELETE CASCADE;
-- */

-- DELETE FROM teams WHERE id = 3;

-- -- 🛡️ OBSERVATION 2A: 
-- -- Xavi (The Coach) was WIPED because he was tethered via ON DELETE CASCADE.
-- -- No "Ghost Staff" remain in the system.
-- -- [RESULT: SUCCESS]

-- -- 🛡️ OBSERVATION 2B: 
-- -- Lewandowski and Gavi (The Players) survived! 
-- -- Their 'team_id' was reset to 1 (Free Agents) via ON DELETE SET DEFAULT.
-- -- [RESULT: SUCCESS]


-- -- 🎯 TEST 3: THE CLEANUP TEST (M:N CASCADE)
-- -- Action: Delete the Match (ID 1).
-- DELETE FROM matches WHERE id = 1;

-- -- 🛡️ OBSERVATION 3: 
-- -- I checked the 'teams_matches' bridge table. The links are GONE.
-- -- The Match is erased from history, and the bridge cleaned itself 
-- -- without deleting the Manchester United team.
-- -- [RESULT: SUCCESS]

SELECT * from  teams_matches