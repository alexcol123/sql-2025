-- =========================================================================
-- STAGE 5: Filtering Across Relationships
-- =========================================================================
-- 💊 THE REALIZATION: 
-- You are now searching through the "City" table to find "Users."
-- This is a cross-table search that looks at the whole "Genetic Program."
-- 
-- ⚠️ WARNING: 
-- Because this is an INNER JOIN, only users with a valid Address AND 
-- a valid City will appear. If any link in the chain is broken, 
-- the row is excluded from the simulation.

SELECT 
    u.id AS user_id, 
    u.first_name, 
    u.last_name, 
    a.street, 
    c.name AS city_name
FROM users AS u
INNER JOIN addresses AS a ON u.address_id = a.id
INNER JOIN cities AS c    ON a.city_id = c.id

-- 🎯 OPTION A: Filter by Parent Table (Cities)
-- Postgres looks at the 'City' table and only "keeps" the users connected to it.
-- WHERE c.name = 'Berlin'

-- 🎯 OPTION B: Filter by Intermediate Table (Addresses)
-- Postgres filters based on the "Bridge" table.
-- WHERE a.street = 'Teststreet'

-- 🎯 OPTION C: Logic Gates (Multi-City Search)
-- Using OR broadens the simulation to include multiple city matches.
WHERE c.name = 'Berlin' OR c.name = 'London';