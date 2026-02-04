-- ====================================
-- ROW LEVEL SECURITY (RLS) TUTORIAL FOR BEGINNERS
-- ====================================
-- NOTE: Run this script from the beginning each time to reset everything.
-- ====================================
-- What is Row Level Security (RLS)?
-- RLS is a PostgreSQL feature that lets you control which ROWS a user can see or modify.
-- Think of it like a filter that automatically applies to every query based on who's asking.
--
-- Real-world example: In a multi-tenant app, users should only see their own data,
-- not data belonging to other users.

-- ====================================
-- SETUP: Create Sample Tables
-- ====================================
-- Let's create a simple social media scenario
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS users;

-- Users table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'user' -- 'user', 'moderator', 'admin'
);

-- Posts table
CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200),
    content TEXT,
    is_public BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Comments table
CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(post_id) ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- ====================================
-- INSERT SAMPLE DATA
-- ====================================
INSERT INTO users (username, email, role)
VALUES
    ('alice', 'alice@example.com', 'user'),
    ('bob', 'bob@example.com', 'user'),
    ('charlie', 'charlie@example.com', 'moderator'),
    ('admin_user', 'admin@example.com', 'admin');

INSERT INTO posts (user_id, title, content, is_public)
VALUES
    (1, 'Alice First Post', 'Hello world from Alice', true),
    (1, 'Alice Private Thoughts', 'My private diary', false),
    (2, 'Bob Tech Tips', 'Learn PostgreSQL!', true),
    (2, 'Bob Personal Note', 'My secret project', false);

INSERT INTO comments (post_id, user_id, comment_text)
VALUES
    (1, 2, 'Great post Alice!'),
    (1, 3, 'Welcome to the platform'),
    (3, 1, 'Thanks Bob, very helpful');

-- ====================================
-- EXAMPLE 1: Enable RLS on a Table
-- ====================================
-- First, enable RLS on the posts table
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

-- IMPORTANT: Force RLS even for table owner (otherwise owner bypasses RLS)
ALTER TABLE posts FORCE ROW LEVEL SECURITY;

-- At this point, RLS is enabled but NO policies exist yet.
-- This means ONLY the table owner and superusers can see rows!
-- Regular users will see ZERO rows.

-- Check if RLS is enabled:
SELECT c.relname AS table_name,
    c.relrowsecurity AS row_security_enabled,
    c.relforcerowsecurity AS force_row_security_enabled
FROM pg_class c
    JOIN pg_namespace n ON c.relnamespace = n.oid
WHERE c.relname = 'posts';

-- ====================================
-- EXAMPLE 2: Create Your First Policy
-- ====================================
-- Policy: Users can see all PUBLIC posts
CREATE POLICY posts_public_read ON posts
FOR SELECT
USING (is_public = true);

-- Now if you were logged in as a regular user, you'd see all public posts
-- But you still can't see private posts

-- ====================================
-- EXAMPLE 3: Policy to See Your Own Posts
-- ====================================
-- Policy: Users can see their own posts (even private ones)
CREATE POLICY posts_own_read ON posts
FOR SELECT
USING (user_id = current_setting('app.current_user_id')::INTEGER);

-- Note: current_setting is used to get the current user's ID
-- In a real app, you'd set this when a user logs in
-- To test this, you would set the user:
-- SET app.current_user_id = '1';  -- Pretend to be user 1 (Alice)

-- Multiple policies with the same command (SELECT) are combined with OR
-- So you can see: (public posts) OR (your own posts)

-- ====================================
-- 3.5 to view the policies you added
-- ====================================
SELECT * FROM pg_policies;

-- ====================================
-- EXAMPLE 4: Testing Policies with Different Users
-- ====================================
-- IMPORTANT: Superusers ALWAYS bypass RLS, even with FORCE ROW LEVEL SECURITY!
-- You MUST switch to a non-superuser role to test RLS policies.

-- Step 1: Create a non-superuser role for testing
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'test';
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

-- Step 2: Allow your current user to switch to app_user
GRANT app_user TO current_user;

-- Step 3: Switch to the non-superuser role
SET ROLE app_user;

-- Now simulate being Alice (user_id = 1)
SET app.current_user_id = '1';

-- Alice should see:
-- - All public posts (from policy 1: posts_public_read)
-- - Her own private posts (from policy 2: posts_own_read)
-- - NOT Bob's private post!
SELECT post_id, title, is_public, user_id
FROM posts
ORDER BY post_id;

-- Expected result: 3 rows (NOT 4!)
-- post_id | title                  | is_public | user_id
-- --------+------------------------+-----------+---------
-- 1       | Alice First Post       | true      | 1
-- 2       | Alice Private Thoughts | false     | 1
-- 3       | Bob Tech Tips          | true      | 2

-- Reset to test as Bob
RESET app.current_user_id;

-- Simulate being Bob (user_id = 2)
SET app.current_user_id = '2';

SELECT post_id, title, is_public, user_id
FROM posts
ORDER BY post_id;

-- Expected result: 3 rows
-- post_id | title                  | is_public | user_id
-- --------+------------------------+-----------+---------
-- 1       | Alice First Post       | true      | 1
-- 3       | Bob Tech Tips          | true      | 2
-- 4       | Bob Personal Note      | false     | 2

-- Reset role back to superuser when done testing
RESET ROLE;
RESET app.current_user_id;

-- ====================================
-- EXAMPLE 5: INSERT Policy
-- ====================================
-- Policy: Users can only insert posts as themselves
CREATE POLICY posts_insert ON posts
FOR INSERT
WITH CHECK (user_id = current_setting('app.current_user_id')::INTEGER);

-- WITH CHECK is used for INSERT and UPDATE
-- It checks if the NEW row meets the condition

-- Try to insert as Alice:
SET ROLE app_user;
SET app.current_user_id = '1';

-- This will work (inserting as user_id = 1, which matches current user)
INSERT INTO posts (user_id, title, content)
VALUES (1, 'Alice New Post', 'Testing RLS');

-- This will FAIL (trying to insert as user_id = 2, but current user is 1)
-- INSERT INTO posts (user_id, title, content)
-- VALUES (2, 'Fake Post', 'Trying to impersonate Bob');

RESET ROLE;
RESET app.current_user_id;

-- ====================================
-- EXAMPLE 6: UPDATE Policy
-- ====================================
-- Policy: Users can only update their own posts
CREATE POLICY posts_update ON posts
FOR UPDATE
USING (user_id = current_setting('app.current_user_id')::INTEGER)
WITH CHECK (user_id = current_setting('app.current_user_id')::INTEGER);

-- USING: determines which rows you can update
-- WITH CHECK: ensures the updated values still meet the condition

-- ====================================
-- EXAMPLE 7: DELETE Policy
-- ====================================
-- Policy: Users can only delete their own posts
CREATE POLICY posts_delete ON posts
FOR DELETE
USING (user_id = current_setting('app.current_user_id')::INTEGER);

-- ====================================
-- EXAMPLE 8: Role-Based Policies
-- ====================================
-- Let's add admin privileges

-- Policy: Admins can see ALL posts
CREATE POLICY posts_admin_read ON posts
FOR SELECT
USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE user_id = current_setting('app.current_user_id')::INTEGER
        AND role = 'admin'
    )
);

-- Policy: Moderators can update any post
CREATE POLICY posts_moderator_update ON posts
FOR UPDATE
USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE user_id = current_setting('app.current_user_id')::INTEGER
        AND role IN ('moderator', 'admin')
    )
);

-- ====================================
-- EXAMPLE 9: Complete Setup for Comments Table
-- ====================================
-- Enable RLS
ALTER TABLE comments ENABLE ROW LEVEL SECURITY;
ALTER TABLE comments FORCE ROW LEVEL SECURITY;

-- Everyone can read comments on public posts
CREATE POLICY comments_read ON comments
FOR SELECT
USING (
    EXISTS (
        SELECT 1 FROM posts
        WHERE posts.post_id = comments.post_id
        AND posts.is_public = true
    )
    OR -- Or if it's on your own post
    EXISTS (
        SELECT 1 FROM posts
        WHERE posts.post_id = comments.post_id
        AND posts.user_id = current_setting('app.current_user_id')::INTEGER
    )
);

-- Users can insert comments as themselves
CREATE POLICY comments_insert ON comments
FOR INSERT
WITH CHECK (user_id = current_setting('app.current_user_id')::INTEGER);

-- Users can update their own comments
CREATE POLICY comments_update ON comments
FOR UPDATE
USING (user_id = current_setting('app.current_user_id')::INTEGER);

-- Users can delete their own comments
CREATE POLICY comments_delete ON comments
FOR DELETE
USING (user_id = current_setting('app.current_user_id')::INTEGER);

-- ====================================
-- EXAMPLE 10: Viewing Existing Policies
-- ====================================
-- See all policies on the posts table
SELECT schemaname, tablename, policyname, cmd, qual, with_check
FROM pg_policies
WHERE tablename = 'posts';

-- ====================================
-- EXAMPLE 11: Dropping Policies
-- ====================================
-- To remove a policy:
-- DROP POLICY posts_public_read ON posts;

-- To disable RLS on a table:
-- ALTER TABLE posts DISABLE ROW LEVEL SECURITY;

-- ====================================
-- EXAMPLE 12: Bypassing RLS (For Table Owners)
-- ====================================
-- Table owners and superusers automatically bypass RLS
-- To force table owners to follow RLS:
ALTER TABLE posts FORCE ROW LEVEL SECURITY;

-- To remove forced RLS:
-- ALTER TABLE posts NO FORCE ROW LEVEL SECURITY;

-- NOTE: Even with FORCE, superusers STILL bypass RLS!
-- To truly test RLS, you must use SET ROLE to switch to a non-superuser role.

-- ====================================
-- EXAMPLE 13: PERMISSIVE vs RESTRICTIVE Policies
-- ====================================
-- This is one of the most important concepts in RLS!

-- By default, all policies are PERMISSIVE.

-- PERMISSIVE policies:
--   - Combined with OR
--   - If ANY permissive policy passes, the row is visible
--   - Think: "You can see this row IF policy A passes OR policy B passes"

-- RESTRICTIVE policies:
--   - Combined with AND (with other restrictive policies)
--   - ALL restrictive policies must pass
--   - PLUS at least one permissive policy must also pass
--   - Think: "You can see this row IF (any permissive passes) AND (all restrictive pass)"

-- ----------------------------------------
-- Example: Only show recent posts
-- ----------------------------------------
-- Let's say we want users to see:
--   - Public posts OR their own posts (permissive - what we already have)
--   - BUT only if the post is less than 30 days old (restrictive)

-- First, add a restrictive policy that limits to recent posts
CREATE POLICY posts_recent_only ON posts AS RESTRICTIVE
FOR SELECT
USING (created_at > NOW() - INTERVAL '30 days');

-- Now the logic is:
-- Row visible = (is_public OR user_id = current_user) AND (created_at > 30 days ago)

-- ----------------------------------------
-- Visual comparison:
-- ----------------------------------------
/*
WITHOUT RESTRICTIVE (only permissive policies):

Policy A: is_public = true
Policy B: user_id = current_user

Result: A OR B
(See public posts OR your own posts)


WITH RESTRICTIVE:

Permissive A: is_public = true
Permissive B: user_id = current_user
Restrictive C: created_at > 30 days ago

Result: (A OR B) AND C
(See public posts OR your own posts, BUT only if recent)
*/

-- ----------------------------------------
-- Real-world use cases for RESTRICTIVE:
-- ----------------------------------------

-- 1. Time-based restrictions (only recent data)
-- CREATE POLICY data_retention AS RESTRICTIVE ON posts
-- FOR SELECT USING (created_at > NOW() - INTERVAL '1 year');

-- 2. Soft delete (hide deleted records from everyone)
-- First add: ALTER TABLE posts ADD COLUMN deleted_at TIMESTAMP;
-- CREATE POLICY hide_deleted AS RESTRICTIVE
-- ON posts FOR SELECT
-- USING (deleted_at IS NULL);

-- 3. Account status (only show data if account is active)
-- CREATE POLICY active_accounts_only AS RESTRICTIVE
-- ON posts FOR SELECT
-- USING (
--     EXISTS (
--         SELECT 1 FROM users
--         WHERE users.user_id = posts.user_id
--         AND users.status = 'active'
--     )
-- );

-- 4. Feature flags (hide content not yet released)
-- CREATE POLICY feature_released AS RESTRICTIVE
-- ON features FOR SELECT
-- USING (release_date <= NOW());

-- ----------------------------------------
-- Testing PERMISSIVE vs RESTRICTIVE
-- ----------------------------------------
-- Let's see the difference in action
SET ROLE app_user;
SET app.current_user_id = '1';

-- With only permissive policies, Alice sees all her posts + all public posts
-- With the restrictive policy added, she only sees posts from the last 30 days
SELECT post_id, title, is_public, created_at
FROM posts
ORDER BY post_id;

RESET ROLE;
RESET app.current_user_id;

-- ----------------------------------------
-- Check policy type in pg_policies
-- ----------------------------------------
SELECT policyname, permissive, cmd, qual
FROM pg_policies
WHERE tablename = 'posts';
-- permissive = 'PERMISSIVE' or 'RESTRICTIVE'

-- ----------------------------------------
-- Drop the restrictive policy if you don't want it
-- ----------------------------------------
-- DROP POLICY posts_recent_only ON posts;

-- ====================================
-- PRACTICE EXERCISES
-- ====================================
-- Try these on your own:

-- 1. Create a policy where users can only see comments they wrote

-- 2. Create a policy where users with role 'moderator' can delete any comment

-- 3. Add a 'draft' status to posts and create a policy where:
--    - Published posts are visible to everyone
--    - Draft posts are only visible to the author

-- 4. Create a policy that lets users see posts from users they follow
--    (Hint: You'll need to create a 'follows' table first)

-- ====================================
-- REAL-WORLD USAGE PATTERN
-- ====================================
-- In a real application, you would typically:

-- 1. Set the current user when they log in:
--
-- SET app.current_user_id = '123';
--
-- Or using a function:
--
-- CREATE FUNCTION set_current_user(uid INTEGER) RETURNS void AS $$
-- BEGIN
--     PERFORM set_config('app.current_user_id', uid::TEXT, false);
-- END;
-- $$ LANGUAGE plpgsql;

-- 2. Your application code would call this at the start of each session
-- 3. All subsequent queries automatically respect RLS

-- ====================================
-- KEY TAKEAWAYS
-- ====================================
/*
1. RLS = Row Level Security - controls which ROWS users can access
2. Enable with: ALTER TABLE table_name ENABLE ROW LEVEL SECURITY;
3. Create policies with: CREATE POLICY policy_name ON table_name
4. Policies can be for: SELECT, INSERT, UPDATE, DELETE, or ALL
5. USING clause: determines which rows are visible/modifiable
6. WITH CHECK clause: validates new/updated rows (for INSERT/UPDATE)
7. Multiple PERMISSIVE policies are combined with OR (default behavior)
8. RESTRICTIVE policies are combined with AND and require at least one permissive to pass
   - Formula: (any PERMISSIVE passes) AND (all RESTRICTIVE pass)
9. Use current_setting() to get the current user context
10. Table owners bypass RLS unless you use FORCE ROW LEVEL SECURITY
11. SUPERUSERS ALWAYS BYPASS RLS - use SET ROLE to test with a regular role!
12. View policies with: SELECT * FROM pg_policies;
*/

-- ====================================
-- COMMON PATTERNS
-- ====================================

-- Pattern 1: Tenant Isolation (Multi-tenant apps)
-- USING (tenant_id = current_setting('app.tenant_id')::INTEGER)

-- Pattern 2: Hierarchical Access (Manager sees team's data)
-- USING (manager_id = current_user_id OR user_id = current_user_id)

-- Pattern 3: Time-based Access (Only see recent records)
-- USING (created_at > NOW() - INTERVAL '30 days')

-- Pattern 4: Status-based Access (Only see approved records)
-- USING (status = 'approved' OR owner_id = current_user_id)

-- Pattern 5: Soft Delete with RESTRICTIVE (hide deleted from everyone)
-- CREATE POLICY hide_deleted AS RESTRICTIVE ON table_name
-- FOR SELECT USING (deleted_at IS NULL);

-- Pattern 6: Data Retention with RESTRICTIVE (only show recent data)
-- CREATE POLICY recent_only AS RESTRICTIVE ON table_name
-- FOR SELECT USING (created_at > NOW() - INTERVAL '1 year');

-- ====================================
-- TROUBLESHOOTING TIPS
-- ====================================
/*
If you suddenly see no rows after enabling RLS:
1. Make sure you created policies!
2. Check if the current_setting values are set correctly
3. View your policies: SELECT * FROM pg_policies WHERE tablename = 'your_table';
4. Temporarily disable RLS to test: ALTER TABLE table_name DISABLE ROW LEVEL SECURITY;

If RLS seems to not be working (you see ALL rows):
1. You're probably connected as a superuser - superusers ALWAYS bypass RLS!
2. Create a test role and use SET ROLE to switch:

   CREATE ROLE app_user WITH LOGIN PASSWORD 'test';
   GRANT USAGE ON SCHEMA public TO app_user;
   GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
   GRANT app_user TO current_user;
   SET ROLE app_user;

3. Now test your queries - RLS will be enforced
4. Use RESET ROLE; to switch back to superuser
*/
