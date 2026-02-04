/* 
 =========================================================================
 PROJECT GOAL: 
 Transform raw training logs into high-level combat intelligence. 
 Master the shift from "Processing Rows" to "Analyzing the Signal."
 =========================================================================
*/

-- 🎯 OBJECTIVE 1: BASIC COMPRESSION
-- The Mission: Find the total number of sessions, the highest score, 
-- the lowest score, the average score, and the total points.
SELECT 
    COUNT(*) AS total_sessions,
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score,
    ROUND(AVG(score), 2) AS average_score,
    SUM(score) AS total_points
FROM training_logs;


-- 🎯 OBJECTIVE 2: RELATIONAL AGGREGATION
-- The Mission: Show Operator Name and their Average Score, 
-- but only for programs with a difficulty higher than 7.
-- 💊 ARCHITECT NOTE: Filter the atoms (WHERE) before doing the math.
SELECT 
    o.name AS operator_name, 
    ROUND(AVG(tl.score), 2) AS avg_score
FROM training_logs AS tl
JOIN operators AS o ON tl.operator_id = o.id
JOIN programs AS p  ON tl.program_id = p.id
WHERE p.difficulty > 7
GROUP BY o.id, o.name;


-- 🎯 OBJECTIVE 3: THE BUCKET PRINCIPLE
-- The Mission: Calculate the total points earned per 'Program Title'.
SELECT 
    p.title AS program_title, 
    SUM(tl.score) AS total_points
FROM programs AS p
JOIN training_logs AS tl ON p.id = tl.program_id
GROUP BY p.id, p.title;


-- 🎯 OBJECTIVE 4: THE DOUBLE FIREWALL (WHERE + HAVING)
-- The Mission: Identify High-Activity Programs (Total > 150) 
-- while ignoring "Low Effort" individual sessions (Score <= 30).
-- 💊 ARCHITECT NOTE: WHERE filters rows; HAVING filters the buckets.
SELECT 
    p.title AS program_title,
    SUM(tl.score) AS combined_score
FROM training_logs AS tl
JOIN programs AS p ON tl.program_id = p.id
WHERE tl.score > 30           -- 🛡️ Firewall 1: Row Level
GROUP BY p.id, p.title
HAVING SUM(tl.score) > 150;   -- 🛡️ Firewall 2: Group Level


-- 🎯 OBJECTIVE 5: RELATIONAL INCEPTION (Nested CTEs)
-- The Mission: Find the 'Name' of the operator(s) with the 
-- absolute lowest total score in the entire system.
WITH operator_sums AS (
  SELECT o.name, SUM(tl.score) AS total_points
  FROM operators o
  JOIN training_logs tl ON o.id = tl.operator_id
  GROUP BY o.id, o.name
),
min_finder AS (
  SELECT MIN(total_points) AS the_floor FROM operator_sums
)
SELECT * FROM operator_sums 
WHERE total_points = (SELECT the_floor FROM min_finder);


-- 🎯 OBJECTIVE 6: THE GLOBAL WINDOW
-- The Mission: Show every log entry and add a column for the 
-- 'Global Average Score' next to every row.
-- 💊 ARCHITECT NOTE: OVER() sees the whole table without squashing it.
SELECT 
    operator_id, 
    score, 
    ROUND(AVG(score) OVER(), 2) AS global_avg
FROM training_logs;


-- 🎯 OBJECTIVE 7: SEGMENTED REALITY
-- The Mission: Show every log entry and add the 'Average Score' 
-- for that specific Program next to the individual score.
SELECT 
    operator_id, 
    program_id,
    score,
    ROUND(AVG(score) OVER(PARTITION BY program_id), 2) AS program_avg
FROM training_logs;


-- 🎯 OBJECTIVE 8: THE LABELED LEADERBOARD
-- The Mission: Rank the operators by score within each specific program.
-- 💊 ARCHITECT NOTE: We join for names, then use RANK() to find the Alphas.
SELECT 
    o.name AS operator_name, 
    p.title AS program_name, 
    tl.score,
    RANK() OVER(
        PARTITION BY p.id 
        ORDER BY tl.score DESC
    ) AS program_rank
FROM training_logs AS tl
JOIN operators AS o ON tl.operator_id = o.id
JOIN programs AS p  ON tl.program_id = p.id
ORDER BY program_name, program_rank;

/*
 🚀 ARCHITECT'S FINAL NOTE:
 "I have mastered the balance between the atom and the cloud. 
 The simulation is no longer a mystery; it is a stream of 
 structured intelligence ready for manifestation in the UI."
 =========================================================================
*/