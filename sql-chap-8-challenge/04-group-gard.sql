/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 4: THE DOUBLE FIREWALL (Reloaded)
 =========================================================================
 THE GOAL: High-Activity Programs (Total > 150) excluding low-effort sessions.
 
 🧠 THE STRATEGY: 
 Modular Architecture. We break the reality into three distinct layers:
 1. Cleanse (Remove trash atoms).
 2. Aggregate (Create the buckets).
 3. Manifest (The final view with Labels).
 =========================================================================
*/

WITH 
-- STEP 1: THE CLEANSER (Row-level filtering)
cleaned_sessions AS (
  SELECT program_id, score
  FROM training_logs
  WHERE score > 30 -- 🛡️ Firewall 1: Discard quitters
),

-- STEP 2: THE COMPRESSOR (The Math)
program_performance AS (
  SELECT program_id, SUM(score) AS combined_score
  FROM cleaned_sessions
  GROUP BY program_id
), 

-- STEP 3: THE CONSTRUCT (Joining and Post-Math filtering)
final_report AS (
  SELECT p.title, pp.combined_score
  FROM program_performance pp
  JOIN programs p ON p.id = pp.program_id
  WHERE pp.combined_score > 150 -- 🛡️ Firewall 2: Discard low-activity buckets
)

-- 🏁 THE TRIGGER: Activate the pipeline
SELECT * FROM final_report; 

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 4:
 "I prefer a Modular CTE Architecture for complex transformations. 
 By decoupling data cleansing from relational mapping, I optimize the 
 Execution Plan—performing arithmetic on numeric IDs before joining 
 heavy string labels. This creates a self-documenting pipeline that is 
 easily auditable and highly performant at scale."
 =========================================================================
*/