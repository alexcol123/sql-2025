/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 3: PROGRAM ENERGY TOTALS
 =========================================================================
 THE GOAL: Calculate the total mass of points earned per Program Title.
 
 🧠 THE STRATEGY: 
 Grouping by the unique 'p.id' ensures we handle "Duplicate Name" glitches. 
 If two programs are named 'Kung Fu', we keep their energy separate.
 =========================================================================
*/

SELECT 
    p.title AS program_title, 
    SUM(tl.score) AS total_points
FROM programs AS p
JOIN training_logs AS tl ON p.id = tl.program_id
GROUP BY p.id; -- 🛡️ THE ANCHOR: Ensures unique buckets for every program ID.

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 3:
 "I architect my GROUP BY clauses around Surrogate Keys to prevent 
 label collisions. This ensures the mathematical integrity of the 
 simulation, guaranteeing that aggregate measures represent distinct 
 entities even if they share identical natural labels (titles)."
 =========================================================================
*/