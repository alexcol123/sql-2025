/* 
⚽ CHALLENGE: THE PRO SOCCER LEAGUE SIMULATION (THE FULL RED PILL TEST)

THE BLUEPRINT:
1. STADIUMS: The physical anchors of the simulation.
2. TEAMS: Relies on Stadiums for a home. 
3. COACHES: Each team has exactly ONE head coach (1:1 Relationship).
4. PLAYERS: Many players belong to ONE team (1:N Relationship).
5. MATCHES: Independent events in time.
6. TEAM_MATCHES: The bridge connecting Teams to Matches (M:N Relationship).

THE RULES OF PHYSICS (Referential Integrity):
- If a Stadium is deleted -> Teams at that stadium become 'Homeless' (SET NULL).
- If a Team is deleted -> Its Coach is fired automatically (CASCADE).
- If a Team is deleted -> Its Players move to the 'Free Agents' team (SET DEFAULT).
- If a Match is deleted -> The links in the bridge table vanish (CASCADE).

=========================================================================
STEP 1: THE CONSTRUCTION (DNA)
=========================================================================
TASK: Create the 6 tables in the correct order to avoid dependency errors.

1. stadiums (id, name, capacity)
2. teams (id, name, stadium_id) -> stadium_id refers to stadiums
3. coaches (id, name, team_id) -> team_id UNIQUE (1:1) refers to teams
4. players (id, name, team_id) -> team_id DEFAULT 1 refers to teams
5. matches (id, match_date, result_score)
6. team_matches (id, team_id, match_id) -> Junction for M:N

=========================================================================
STEP 2: POPULATION (MANIFESTATION)
=========================================================================
TASK: Insert the following data into your simulation.

1. Add 2 Stadiums: 'Old Trafford' (74000) and 'Camp Nou' (99000).
2. Add 3 Teams: 
   - 'Free Agents' (ID 1 - This is your default bucket).
   - 'Manchester United' (linked to Old Trafford).
   - 'FC Barcelona' (linked to Camp Nou).
3. Add 2 Coaches: 'Erik ten Hag' (Man Utd) and 'Xavi' (Barca).
4. Add 4 Players: 
   - 'Marcus Rashford' (Man Utd)
   - 'Bruno Fernandes' (Man Utd)
   - 'Robert Lewandowski' (Barca)
   - 'Gavi' (Barca)
5. Add 1 Match: '2024-05-20', Result: '2-1'.
6. Assign Teams to the Match: Link both Man Utd and Barca to that 1 Match.

=========================================================================
STEP 3: INTELLIGENCE (X-RAY QUERIES)
=========================================================================
TASK: Write queries to see the "Green Rain" behind the UI.

1. TRIPLE JOIN: Show Player Name, their Team Name, and their Stadium Name.
2. 1:1 JOIN: Show every Coach and the name of the Team they lead.
3. M:N TRACE: Show the Date of the Match and the Names of the two teams playing in it.
4. LEFT JOIN: Show all Stadiums and any Teams assigned to them (including empty stadiums).

=========================================================================
STEP 4: CHAOS & SURVIVAL (THE ARCHITECT'S TEST)
=========================================================================
TASK: Test if your survival rules (Referential Integrity) actually work.

1. THE HOMELESS TEST: Delete 'Old Trafford'. 
   - Check the 'teams' table. Did Manchester United survive? Is its stadium_id NULL?
   
2. THE FIRE TEST: Delete the team 'FC Barcelona'.
   - Check the 'coaches' table. Is Xavi gone? (CASCADE).
   - Check the 'players' table. Are Lewandowski and Gavi now on Team 1? (SET DEFAULT).
   
3. THE CLEANUP TEST: Delete the Match.
   - Check the 'team_matches' bridge. Are the links gone? (CASCADE).

=========================================================================
*/

-- START YOUR MISSION BELOW: