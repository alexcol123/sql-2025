-- =========================================================================
-- STEP 2: POPULATION (MANIFESTATION)
-- =========================================================================
-- TASK: Insert the following data into your simulation.

-- 1. Add 2 Stadiums: 'Old Trafford' (74000) and 'Camp Nou' (99000).
-- 2. Add 3 Teams: 
--    - 'Free Agents' (ID 1 - This is your default bucket).
--    - 'Manchester United' (linked to Old Trafford).
--    - 'FC Barcelona' (linked to Camp Nou).
-- 3. Add 2 Coaches: 'Erik ten Hag' (Man Utd) and 'Xavi' (Barca).
-- 4. Add 4 Players: 
--    - 'Marcus Rashford' (Man Utd)
--    - 'Bruno Fernandes' (Man Utd)
--    - 'Robert Lewandowski' (Barca)
--    - 'Gavi' (Barca)
-- 5. Add 1 Match: '2024-05-20', Result: '2-1'.
-- 6. Assign Teams to the Match: Link both Man Utd and Barca to that 1 Match.

-- 1. STADIUMS
-- INSERT INTO stadiums (name, capacity) 
-- VALUES ('Old Trafford', 74000), ('Camp Nou', 99000) 
-- RETURNING id; -- Note the IDs (usually 1 and 2)

-- -- 2. TEAMS
-- -- We create 'Free Agents' FIRST so it gets ID 1
-- INSERT INTO teams (name, stadium_id) 
-- VALUES ('Free Agents', NULL), ('Manchester United', 1), ('FC Barcelona', 2) 
-- RETURNING id; -- Note: Man Utd = 2, Barca = 3

-- -- 3. COACHES
-- INSERT INTO coaches (name, team_id) 
-- VALUES ('Erik ten Hag', 2), ('Xavi', 3);

-- -- 4. PLAYERS
-- INSERT INTO players (name, team_id) 
-- VALUES ('Marcus Rashford', 2), ('Bruno Fernandes', 2), 
--        ('Robert Lewandowski', 3), ('Gavi', 3);

-- -- 5. MATCHES
-- INSERT INTO matches (match_date, result_score) 
-- VALUES ('2024-05-20', '2-1') 
-- RETURNING id; -- Note: Match ID = 1

-- -- 6. TEAM_MATCHES (The Bridge)
-- INSERT INTO teams_matches (team_id, match_id) 
-- VALUES (2, 1), (3, 1);


INSERT INTO stadiums (name, capacity) 
VALUES ('a Bowl', 94000), ('ad', 15000) 
RETURNING *; -- Note the IDs (usually 1 and 2)
