/* 
📚 THE RED PILL: INNER JOIN vs. LEFT JOIN
=========================================================================
Join Type     The Rule             The "Red Pill" Result
----------    -------              ---------------------
INNER JOIN    Match or Vanish      Only shows rows where a connection exists. 
                                   If a City has no Address, the City disappears.

LEFT JOIN     The Anchor Rule      Keeps ALL rows from the first (LEFT) table. 
                                   If no match is found, columns are filled with NULL.
=========================================================================
*/

-- THE ARCHITECT'S DECISION: LEFT vs. INNER in Next.js
-- =========================================================================

-- 💊 THE UI RULE (LEFT JOIN):
-- Use LEFT JOIN for almost all "List" views in React. 
-- It is better to show a row with a missing value (NULL) 
-- than to let the entire row vanish from the user's screen.

-- 💊 THE BUSINESS RULE (INNER JOIN):
-- Use INNER JOIN for "Strict" logic. 
-- If you are calculating a total price or checking permissions, 
-- you ONLY want rows that have a perfect relational match.

-- 💊 THE PRISMA REALIZATION:
-- When you use 'include: { address: true }' in Prisma, Prisma 
-- often uses multiple queries or LEFT JOINs. 
-- It chooses "Total Reality" (Left Join) because it is safer 
-- for the frontend.



-- =========================================================================
-- TASK 1: THE MUTUAL AGREEMENT (BASIC INNER JOIN)
-- =========================================================================
-- 💊 THE REALIZATION: "Strict Reality."
-- We only see Cities that have at least one Address record. 
-- Empty cities vanish from the simulation here.
SELECT c.name AS city_name, a.street, a.house_number
FROM cities AS c
INNER JOIN addresses AS a ON c.id = a.city_id;


-- =========================================================================
-- TASK 2: TOTAL REALITY (CHAINED LEFT JOIN)
-- =========================================================================
-- 💊 THE REALIZATION: "No City Left Behind."
-- We see every City, even if they have NO addresses and NO users.
-- This is the "Audit View" used to find vacancies in the system.
SELECT c.name AS city_name, u.first_name, u.last_name, a.street, a.house_number
FROM cities AS c
LEFT JOIN addresses AS a ON c.id = a.city_id
LEFT JOIN users AS u ON u.address_id = a.id;


-- =========================================================================
-- TASK 2.5: STRICT RELATIONAL VIEW (CHAINED INNER JOIN)
-- =========================================================================
-- 💊 THE REALIZATION: "Only Complete Records."
-- This only shows rows where the City has an Address AND that Address 
-- has a User. If any link is missing, the whole row is deleted.
SELECT c.name AS city_name, u.first_name, u.last_name, a.street, a.house_number
FROM cities AS c
INNER JOIN addresses AS a ON c.id = a.city_id
INNER JOIN users AS u ON u.address_id = a.id;


-- =========================================================================
-- TASK 3: THE HYBRID TRAP (LEFT JOIN + INNER JOIN)
-- =========================================================================
-- ⚠️ WARNING: The INNER JOIN at the end acts as a "Bouncer."
-- 💊 THE REALIZATION: Even though the LEFT JOIN "saved" the City, 
-- the INNER JOIN at the end will delete the entire row if no user is found. 
-- This accidentally turns your "Total Reality" back into "Strict Reality."
-- Use this ONLY if you want Cities with at least one User, regardless of Address.
SELECT c.name AS city_name, u.first_name, u.last_name, a.street, a.house_number
FROM cities AS c
LEFT JOIN addresses AS a ON c.id = a.city_id
INNER JOIN users AS u ON u.address_id = a.id;