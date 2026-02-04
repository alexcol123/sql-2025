-- -- =========================================================================
-- -- STAGE 6: The Left Join (Order Matters!)
-- -- =========================================================================

-- -- 🎯 SCENARIO A: "No User Left Behind"
-- -- This keeps ALL users. If a user has no address, they still appear,
-- -- but their street and city columns will be NULL.
-- -- Use this for: A master list of all registered humans.
-- SELECT *
-- FROM users AS u 
-- LEFT JOIN addresses AS a ON a.id = u.address_id;


-- -- 🎯 SCENARIO B: "No House Left Behind"
-- -- This keeps ALL addresses. If an address is empty (no user lives there),
-- -- it still appears, but the user_name columns will be NULL.
-- -- Use this for: Finding "Empty Houses" in your simulation.
-- SELECT *
-- FROM addresses AS a
-- LEFT JOIN users AS u ON a.id = u.address_id;


-- =========================================================================
-- The Chained Left Join (The Master Audit)
-- =========================================================================
-- This query is designed to show the status of every ADDRESS in the system.
-- It answers: "Who lives here, and which city is this house in?"

SELECT *
FROM addresses AS a
-- 1. Look for users, but keep the address if no one is found.
LEFT JOIN users AS u ON a.id = u.address_id
-- 2. Look for cities, but keep the address even if the city link is missing.
LEFT JOIN cities AS c ON c.id = a.city_id;