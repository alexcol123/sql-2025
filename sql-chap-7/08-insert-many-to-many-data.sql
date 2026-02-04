-- -- =========================================================================
-- -- TASK 1: POPULATING THE INHABITANTS
-- -- =========================================================================
-- -- 💊 THE REALIZATION: We manifest the nodes (Users) before the edges (Friends).
-- -- 'RETURNING *' is our diagnostic tool to see the IDs generated for the web.

INSERT INTO users (first_name)
VALUES 
  ('Max'), ('Manuel'), ('Julie'), ('Anna'), 
  ('Michael'), ('Sarah'), ('Chris'), ('Monica')
RETURNING *;


-- -- =========================================================================
-- -- TASK 2: WEAVING THE SOCIAL WEB (Friendships)
-- -- =========================================================================
-- -- ⚠️ WARNING: We must obey the 'Canonical Check' (user_id < friend_id).
-- -- The database engine will REJECT (2, 1) to force a single source of truth.
-- -- This ensures we don't have redundant data clones in our simulation.

INSERT INTO users_friends (user_id, friend_id)
VALUES 
  (1, 2), -- Max & Manuel
  (1, 3), -- Max & Julie
  (2, 4), -- Manuel & Anna
  (3, 5), -- Julie & Michael
  (4, 6), -- Anna & Sarah
  (5, 7), -- Michael & Chris
  (6, 8), -- Sarah & Monica
  (7, 8); -- Chris & Monica


-- -- =========================================================================
-- -- TASK 3: THE DOUBLE-MIRROR QUERY (Self-Join)
-- -- =========================================================================
-- -- 💊 THE X-RAY VISION: Because both sides of the friendship point to the 
-- -- SAME table, we must join the 'users' table TWICE.
-- -- We use Aliases (u1 and u2) to create two "logical mirrors" of the users.

SELECT 
    u1.first_name AS user_a,
    u2.first_name AS user_b
FROM users_friends AS uf
JOIN users AS u1 ON uf.user_id = u1.id
JOIN users AS u2 ON uf.friend_id = u2.id;