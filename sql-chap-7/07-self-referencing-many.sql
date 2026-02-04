/* 
 📚 STAGE 30: SYMMETRIC RELATIONSHIPS (Friendships)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Self-M:N        Linking a table      A junction table where both Foreign 
                 to itself.           Keys point back to the same parent.
 
 Canonical Check (user_id < friend_id) Forces a strict order. Prevents 
                                      redundant "Mirror Rows" (e.g., 1-2 
                                      and 2-1) from wasting space.
 =========================================================================
 */

-- =========================================================================
-- 1. THE ENTITY: USERS
-- =========================================================================
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(300) NOT NULL
);

-- =========================================================================
-- 2. THE BRIDGE: USERS_FRIENDS (The Social Handshake)
-- =========================================================================
CREATE TABLE users_friends (
  user_id INT REFERENCES users(id) ON DELETE CASCADE,
  friend_id INT REFERENCES users(id) ON DELETE CASCADE,
  
  -- 💊 THE CANONICAL CONSTRAINT:
  -- This ensures that for any friendship, the smaller ID is always on the left.
  -- Result: You can't have both (1, 2) AND (2, 1). Only (1, 2) is allowed.
  -- This saves 50% of your disk space and prevents data glitches.
  CHECK (user_id < friend_id),
  
  -- 💊 THE COMPOSITE KEY:
  -- The pair itself is the unique identity of the friendship.
  PRIMARY KEY (user_id, friend_id)
);