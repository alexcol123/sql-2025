/* 
 📚 STAGE 29: POPULATING AND SCANNING THE TREE
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Level 0 (Root)  The Top Node         The entity with NO supervisor (NULL). 
                                      The source of the chain.

 Adjacency Join  Self-Join            Joining a table to itself to see 
                                      immediate Parent-Child pairs.

 Recursive CTE   The Deep Scan        A specialized query that loops until it 
                                      finds the end of every branch.
 =========================================================================
 */

-- =========================================================================
-- TASK 1: THE HIERARCHICAL SEED (Order Matters!)
-- =========================================================================
-- 💊 THE ARCHITECT'S ORDER: We must manifest the Bosses before the 
-- subordinates to satisfy Referential Integrity.

-- 1. THE ROOT (CEO)
INSERT INTO employees (first_name, last_name, supervisor_id)
VALUES ('Morpheus', 'Captain', NULL);

-- 2. THE MANAGERS (Referencing ID 1)
INSERT INTO employees (first_name, last_name, supervisor_id)
VALUES 
  ('Neo', 'Anderson', 1), 
  ('Trinity', 'Moss', 1);

-- 3. THE SUBORDINATES (Referencing ID 2 and 3)
INSERT INTO employees (first_name, last_name, supervisor_id)
VALUES 
  ('Dozer', 'Tankson', 2), 
  ('Cypher', 'Reagan', 2), 
  ('Mouse', 'Digital', 2),
  ('Smith', 'Agent', 3),   
  ('Brown', 'Agent', 3),   
  ('Jones', 'Agent', 3),   
  ('Oracle', 'Prophet', 3);

-- =========================================================================
-- TASK 2: THE SURFACE SCAN (The Self-Join)
-- =========================================================================
-- 💊 THE REALIZATION: This only shows 1 level of depth. 
-- It answers: "Who is my immediate boss?"
SELECT 
    e.first_name AS staff_name,
    s.first_name AS boss_name
FROM employees AS e
LEFT JOIN employees AS s ON e.supervisor_id = s.id
ORDER BY boss_name;


-- =========================================================================
-- TASK 3: THE DEEP SCAN (The Recursive CTE)
-- =========================================================================
-- 💊 THE MOFO MOVE: This query follows the "Green Rain" all the way down.
-- It calculates the 'Level' (Depth) of every employee automatically.

WITH RECURSIVE org_chart AS (
  -- 1. BASE CASE: Find the humans at the top (The Root)
  SELECT id, first_name, supervisor_id, 1 AS level
  FROM employees
  WHERE supervisor_id IS NULL

  UNION ALL

  -- 2. RECURSIVE STEP: Join the table back to our "Found" list
  -- This "follows the pipe" down to the next generation.
  SELECT e.id, e.first_name, e.supervisor_id, oc.level + 1
  FROM employees e
  INNER JOIN org_chart oc ON e.supervisor_id = oc.id
)
SELECT * FROM org_chart ORDER BY level;