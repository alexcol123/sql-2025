/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 2: SURGICAL SCORE TRACE
 =========================================================================
 THE GOAL: Show Operator Name and Average Score for elite programs (Diff > 7).
 
 🧠 THE STRATEGY: 
 Use "Predicate Pushdown"—filter the raw rows (WHERE) before the engine 
 calculates the average. This keeps the Event Loop free and memory low.

 💊 THE RED PILL RESULT: 
 High-resolution performance metrics across three normalized tables.
 =========================================================================
*/

SELECT 
    o.name AS operator_name,
    ROUND(AVG(tl.score), 2) AS average_score
FROM training_logs AS tl
JOIN operators AS o ON tl.operator_id = o.id
JOIN programs AS p  ON tl.program_id = p.id
WHERE p.difficulty > 7          -- 🛡️ THE ROW GUARD: Filtering the atoms
GROUP BY o.id;                  -- 🛡️ ARCHITECT MOVE: Grouping by Primary Key

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 2:
 "I leverage Primary Key Functional Dependency in PostgreSQL to optimize 
 grouping operations. By filtering predicates in the WHERE clause prior 
 to aggregation, I ensure the execution plan remains lean, processing 
 only high-difficulty data points to maintain sub-millisecond response times."
 =========================================================================
*/