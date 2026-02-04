/* 
 =========================================================================
 🎯 MISSION OBJECTIVE 8: THE LEADERBOARD PROTOCOL
 =========================================================================
 THE GOAL: Rank operators within each program by their score.
 
 🧠 THE STRATEGY: 
 The Triple Handshake. Join for labels (Human Names), then apply 
 the RANK() window function to find the Alpha in every room.
 =========================================================================
 */
SELECT o.name AS operator_name,
  -- 💊 Human Identity
  p.title AS program_name,
  -- 💊 Program Label
  tl.score,
  -- 💊 Performance Data
  RANK() OVER(
    PARTITION BY p.id -- 🛡️ Group ranking by the unique ID
    ORDER BY tl.score DESC -- 🛡️ Highest score takes Rank #1
  ) AS program_rank
FROM training_logs AS tl
  JOIN operators AS o ON tl.operator_id = o.id
  JOIN programs AS p ON tl.program_id = p.id
ORDER BY program_name,
  program_rank;
-- 🏁 Sorted for the UI view
/*
 💡 PORTFOLIO "MOFO" TIP for Objective 8:
 "I implement real-time ranking using Partitioned Window Functions. By 
 avoiding the destructive nature of GROUP BY, I maintain full data 
 granularity, enabling the UI to render individual performance metrics 
 alongside relative ranks. This is essential for high-concurrency systems 
 like my 'Iron Bid' auction project."
 =========================================================================
 */