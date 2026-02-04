/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 6: THE GLOBAL CONTEXT
 =========================================================================
 THE GOAL: Show every log and the Global Average alongside it.
 
 🧠 THE STRATEGY: 
 Non-collapsing Aggregation. We use OVER() to peek at the entire 
 simulation without squashing our individual records.
 =========================================================================
*/

SELECT 
    operator_id, 
    score, 
    ROUND(AVG(score) OVER(), 2) AS global_average_score
FROM training_logs;

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 6:
 "I utilize SQL Window Functions to provide immediate contextual 
 benchmarking. By calculating the global average in-engine, I can deliver 
 comparative data directly to the React UI, allowing for instant 'Peer 
 Performance' visualization without the overhead of client-side loops."
 =========================================================================
*/