/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 7: LOCALIZED BENCHMARKING
 =========================================================================
 THE GOAL: Show every log and the average for THAT SPECIFIC program.
 
 🧠 THE STRATEGY: 
 Partitioning. We divide the Matrix into logical segments (programs) 
 and run the math independently for each room.
 =========================================================================
*/

SELECT 
    operator_id, 
    score, 
    ROUND(AVG(score) OVER(PARTITION BY program_id), 2) AS program_average_score
FROM training_logs;

/*
 💡 PORTFOLIO "MOFO" TIP for Objective 7:
 "I leverage PARTITION BY to generate segmented analytics. This allows 
 the database to calculate relative performance metrics within specific 
 categories—like program difficulty—ensuring that our Next.js dashboard 
 displays intelligent, category-aware data points."
 =========================================================================
*/