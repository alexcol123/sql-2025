-- -- =========================================================================
-- -- STAGE 1: The Basic Join (The "Discovery" Phase)
-- -- =========================================================================
-- -- This tells Postgres: "Show me every user, and pull in their address data 
-- -- WHERE the address_id matches the address table's id."
-- -- ❌ PROBLEM: You get two 'id' columns, which confuses the frontend/Prisma.
-- SELECT * FROM users
-- INNER JOIN addresses
-- ON users.address_id = addresses.id;

-- -- =========================================================================
-- -- STAGE 2: Aliasing (The "Clean Code" Phase)
-- -- =========================================================================
-- -- Using 'AS u' and 'AS a' makes the query much faster to write.
-- -- It's like giving the tables a "shorthand" nickname in the Matrix.
-- SELECT * 
-- FROM users AS u
-- INNER JOIN addresses AS a
-- ON u.address_id = a.id;

-- -- =========================================================================
-- -- STAGE 3: Explicit Selection (The "Mofo / Architect" Phase)
-- -- =========================================================================
-- -- This is the "Senior Developer" way. 
-- -- 1. We only take the columns we actually need (Performance).
-- -- 2. We specify 'u.id' so Postgres knows we want the USER id, not the ADDRESS id.
-- -- 3. No duplicate ID columns!
-- SELECT 
--     u.id AS user_id, 
--     u.first_name, 
--     u.last_name, 
--     a.street, 
--     a.house_number, 
--     a.city_id
-- FROM users AS u
-- INNER JOIN addresses AS a ON u.address_id = a.id;


-- =========================================================================
-- STAGE 4: Chaining Relationships (User -> Address -> City)
-- =========================================================================
-- This is the "Full Matrix" view. We are jumping across two relationships:
-- 1. Linking the User to their Address.
-- 2. Linking that Address to its City.

SELECT 
    u.id AS user_id, 
    u.first_name, 
    u.last_name, 
    a.street, 
    a.house_number, 
    c.name AS city_name -- Aliasing 'c.name' to 'city_name' for the frontend
FROM users AS u
INNER JOIN addresses AS a ON u.address_id = a.id
INNER JOIN cities AS c    ON a.city_id = c.id;