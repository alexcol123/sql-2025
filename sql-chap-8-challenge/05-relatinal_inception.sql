/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 5: THE GLITCH HUNTER
 =========================================================================
 THE GOAL: Find the name of the operator(s) with the absolute lowest total.
 
 🧠 THE STRATEGY: 
 Three-layer Relational Inception. 
 1. Sum up the energy (points).
 2. Find the mathematical "Floor" of those sums.
 3. Manifest only the records that hit that Floor.

 💊 THE RED PILL RESULT: 
 A "Tie-Resistant" query. If three people tie for the lowest score, 
 they ALL appear. No data is lost to a 'LIMIT 1' glitch.
 =========================================================================
*/

WITH 
-- STEP 1: Calculate sums per identity
total_scores AS (
  SELECT o.name AS operator_name, SUM(tl.score) AS total_score
  FROM training_logs AS tl
  JOIN operators AS o ON tl.operator_id = o.id
  GROUP BY o.id, o.name
),
-- STEP 2: Find the absolute minimum value in the previous set
lowest_value_finder AS (
  SELECT MIN(total_score) AS the_floor FROM total_scores
)
-- STEP 3: Filter the first reality using the second reality
SELECT * FROM total_scores
WHERE total_score = (SELECT the_floor FROM lowest_value_finder);

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 5:
 "I avoid using 'LIMIT 1' for identifying data extremes to maintain 
 Mathematical Completeness. By utilizing Nested Scalar Subqueries, 
 I ensure the system correctly identifies all records in 'Tie' scenarios, 
 preventing the siloing of outliers and ensuring 100% analytical accuracy."
 =========================================================================
*/