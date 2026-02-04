-- =========================================================================
-- STEP 3: INTELLIGENCE (X-RAY QUERIES) - FINALIZED
-- =========================================================================

-- 1. TRIPLE JOIN: Show Player Name, their Team Name, and their Stadium Name.
-- 💊 ARCHITECT NOTE: Anchored to 'players' so no player is left behind.
SELECT 
    p.name AS player_name, 
    t.name AS team_name, 
    s.name AS stadium_name
FROM players AS p 
LEFT JOIN teams AS t ON p.team_id = t.id 
LEFT JOIN stadiums AS s ON t.stadium_id = s.id;


-- 2. 1:1 JOIN: Show every Coach and the name of the Team they lead.
-- 💊 ARCHITECT NOTE: Using LEFT JOIN allows us to see unassigned coaches.
SELECT 
    c.name AS coach_name, 
    t.name AS team_name
FROM coaches AS c  
LEFT JOIN teams AS t ON t.id = c.team_id;


-- 3. M:N TRACE: Show the Date of the Match and the Teams playing in it.

-- Option A: The Flat List (One row per team)
SELECT m.match_date, t.name AS team_name
FROM teams_matches AS tm
INNER JOIN teams AS t ON t.id = tm.team_id
INNER JOIN matches AS m ON m.id = tm.match_id;

-- Option B: The "Single Line" Move (Aggregation)
-- 💊 MOFO MOVE: Aggregating rows into a single 'match_up' string.
SELECT 
    m.match_date, 
    STRING_AGG(t.name, ' vs ') AS match_up
FROM matches AS m
INNER JOIN teams_matches AS tm ON m.id = tm.match_id
INNER JOIN teams AS t         ON t.id = tm.team_id
GROUP BY m.id, m.match_date; 


-- 4. ASSET AUDIT: Show all Stadiums and any Teams assigned to them.
-- 💊 ARCHITECT NOTE: 'stadiums' is the ANCHOR. 
-- Even if a stadium is empty (NULL team), it stays in the report.
SELECT 
    s.name AS stadium_name,
    s.capacity AS stadium_capacity,
    t.name AS team_name
FROM stadiums AS s 
LEFT JOIN teams AS t ON t.stadium_id = s.id
ORDER BY s.name ASC;