-- ====================================
-- HANDLING NULLS WITH JSON_AGG - FOR MERN/NEXT.JS DEVELOPERS
-- ====================================

-- Why do we need to handle NULLs?
-- json_agg returns NULL when there are no rows to aggregate
-- This breaks your React components if they expect an array
-- Example: users.map() will crash if users is NULL!

-- These are REAL scenarios you'll encounter building Next.js/React apps!

-- ====================================
-- SETUP: Typical MERN/Next.js Tables
-- ====================================

DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;

-- Users table (like your auth system)
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    avatar_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW()
);

-- User profiles (additional user info)
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    bio TEXT,
    website VARCHAR(255),
    location VARCHAR(100)
);

-- Posts table (blog posts, tweets, etc.)
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255),
    content TEXT,
    slug VARCHAR(255) UNIQUE,
    published BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Comments table (nested discussions)
CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(id) ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    content TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Likes table (for posts)
CREATE TABLE likes (
    id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(id) ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT NOW(),
    UNIQUE(post_id, user_id)  -- User can only like a post once
);

-- ====================================
-- INSERT SAMPLE DATA
-- ====================================

-- Insert users
INSERT INTO users (username, email, avatar_url) VALUES
('john_dev', 'john@example.com', '/avatars/john.jpg'),
('sarah_codes', 'sarah@example.com', '/avatars/sarah.jpg'),
('mike_tech', 'mike@example.com', '/avatars/mike.jpg'),
('emma_design', 'emma@example.com', '/avatars/emma.jpg'),
('new_user', 'newbie@example.com', NULL);  -- New user, no avatar, no posts yet

-- Insert profiles (notice new_user has no profile yet)
INSERT INTO user_profiles (user_id, bio, website, location) VALUES
(1, 'Full-stack developer', 'https://johndev.com', 'San Francisco'),
(2, 'React enthusiast', 'https://sarahcodes.dev', 'New York'),
(3, 'DevOps engineer', NULL, 'Austin'),
(4, 'UI/UX Designer', 'https://emmadesign.io', 'London');
-- new_user (id=5) has NO profile!

-- Insert posts (new_user has no posts)
INSERT INTO posts (user_id, title, content, slug, published) VALUES
(1, 'Getting Started with Next.js', 'Next.js is amazing...', 'nextjs-intro', true),
(1, 'My Draft Post', 'Work in progress...', 'draft-post', false),
(2, 'React Hooks Deep Dive', 'Let''s explore hooks...', 'react-hooks', true),
(3, 'Docker for Beginners', 'Containerization made easy...', 'docker-intro', true),
(4, 'Design Systems 101', 'Building scalable designs...', 'design-systems', true);
-- new_user has NO posts!

-- Insert comments (some posts have no comments)
INSERT INTO comments (post_id, user_id, content) VALUES
(1, 2, 'Great tutorial!'),
(1, 3, 'Very helpful, thanks!'),
(1, 4, 'Loved this post'),
(3, 1, 'Nice explanation'),
(3, 2, 'Could you cover Docker Compose next?');
-- Posts 2, 4, 5 have NO comments!

-- Insert likes (some posts have no likes)
INSERT INTO likes (post_id, user_id) VALUES
(1, 2), (1, 3), (1, 4),  -- Post 1 has 3 likes
(3, 1), (3, 2),          -- Post 3 has 2 likes
(4, 1);                  -- Post 4 has 1 like
-- Posts 2 and 5 have NO likes!

-- ====================================
-- PROBLEM 1: The NULL Problem
-- API Endpoint: GET /api/users (with their posts)
-- ====================================

-- WITHOUT handling NULLs - THIS WILL BREAK YOUR REACT APP!

SELECT
    u.id,
    u.username,
    u.email,
    jsonb_agg(
        jsonb_build_object(
            'id', p.id,
            'title', p.title,
            'slug', p.slug
        )
    ) AS posts
FROM users u
LEFT JOIN posts p ON u.id = p.user_id
GROUP BY u.id;

-- LOOK AT THE RESULT FOR new_user!
-- new_user has NO posts, so jsonb_agg returns NULL
-- In your React component: posts.map() will CRASH!


-- ====================================
-- SOLUTION 1: Using COALESCE
-- ====================================

SELECT
    u.id,
    u.username,
    u.email,
    u.avatar_url,
    COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'id', p.id,
                'title', p.title,
                'slug', p.slug,
                'published', p.published
            )
        ) FILTER (WHERE p.id IS NOT NULL),
        '[]'::jsonb
    ) AS posts
FROM users u
LEFT JOIN posts p ON u.id = p.user_id
GROUP BY u.id
ORDER BY u.username;

-- NOW new_user HAS AN EMPTY ARRAY [] INSTEAD OF NULL!
-- Your React code works: posts.map() returns empty array ✅


-- ====================================
-- PROBLEM 2: Getting Posts with Comments
-- API Endpoint: GET /api/posts (with comments)
-- ====================================

-- Get all posts with their comments
-- WITHOUT handling NULLs

SELECT
    p.id,
    p.title,
    p.slug,
    jsonb_agg(
        jsonb_build_object(
            'id', c.id,
            'content', c.content,
            'username', u.username
        )
    ) AS comments
FROM posts p
LEFT JOIN comments c ON p.id = c.post_id
LEFT JOIN users u ON c.user_id = u.id
GROUP BY p.id
ORDER BY p.created_at DESC;

-- Posts without comments return NULL for comments array!
-- Your React component will crash on: comments.map()


-- ====================================
-- SOLUTION 2: Posts with Comments (Safe)
-- ====================================

SELECT
    p.id,
    p.title,
    p.slug,
    p.published,
    u.username AS author,
    COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'id', c.id,
                'content', c.content,
                'username', cu.username,
                'created_at', c.created_at
            ) ORDER BY c.created_at DESC  -- Newest comments first
        ) FILTER (WHERE c.id IS NOT NULL),
        '[]'::jsonb
    ) AS comments,
    COUNT(c.id) AS comment_count  -- Bonus: comment count
FROM posts p
JOIN users u ON p.user_id = u.id
LEFT JOIN comments c ON p.id = c.post_id
LEFT JOIN users cu ON c.user_id = cu.id
WHERE p.published = true
GROUP BY p.id, u.username
ORDER BY p.created_at DESC;

-- Perfect! Now every post has a comments array (empty or with data)
-- Your React map() works perfectly ✅


-- ====================================
-- PROBLEM 3: Single Post Detail Page
-- API Endpoint: GET /api/posts/[slug]
-- ====================================

-- This is what you'd query for a single blog post page
-- You want: post data + comments + like count

SELECT
    p.id,
    p.title,
    p.content,
    p.slug,
    u.username AS author,
    u.avatar_url AS author_avatar,
    jsonb_agg(
        jsonb_build_object(
            'id', c.id,
            'content', c.content,
            'username', cu.username,
            'avatar', cu.avatar_url
        )
    ) AS comments
FROM posts p
JOIN users u ON p.user_id = u.id
LEFT JOIN comments c ON p.id = c.post_id
LEFT JOIN users cu ON c.user_id = cu.id
WHERE p.slug = 'nextjs-intro'
GROUP BY p.id, u.username, u.avatar_url;

-- If the post has no comments, comments will be NULL!


-- ====================================
-- SOLUTION 3: Complete Post Detail
-- ====================================

SELECT
    p.id,
    p.title,
    p.content,
    p.slug,
    p.created_at,
    p.updated_at,
    jsonb_build_object(
        'username', u.username,
        'avatar', u.avatar_url,
        'bio', up.bio
    ) AS author,
    -- Comments array (safe)
    COALESCE(
        jsonb_agg(
            DISTINCT jsonb_build_object(
                'id', c.id,
                'content', c.content,
                'username', cu.username,
                'avatar', cu.avatar_url,
                'created_at', c.created_at
            ) ORDER BY jsonb_build_object(
                'id', c.id,
                'content', c.content,
                'username', cu.username,
                'avatar', cu.avatar_url,
                'created_at', c.created_at
            )
        ) FILTER (WHERE c.id IS NOT NULL),
        '[]'::jsonb
    ) AS comments,
    COUNT(DISTINCT c.id) AS comment_count,
    COUNT(DISTINCT l.id) AS like_count
FROM posts p
JOIN users u ON p.user_id = u.id
LEFT JOIN user_profiles up ON u.id = up.user_id
LEFT JOIN comments c ON p.id = c.post_id
LEFT JOIN users cu ON c.user_id = cu.id
LEFT JOIN likes l ON p.id = l.post_id
WHERE p.slug = 'design-systems'  -- Post with no comments
GROUP BY p.id, u.username, u.avatar_url, up.bio;

-- Perfect! Returns empty array for comments, 0 for comment_count ✅


-- ====================================
-- PROBLEM 4: User Profile Page
-- API Endpoint: GET /api/users/[username]
-- ====================================

-- Get user with their profile info AND all their posts
-- This is a common pattern for profile pages

SELECT
    u.id,
    u.username,
    u.email,
    u.avatar_url,
    up.bio,
    up.website,
    up.location,
    COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'id', p.id,
                'title', p.title,
                'slug', p.slug,
                'published', p.published,
                'created_at', p.created_at
            ) ORDER BY p.created_at DESC
        ) FILTER (WHERE p.id IS NOT NULL),
        '[]'::jsonb
    ) AS posts,
    COUNT(p.id) AS post_count
FROM users u
LEFT JOIN user_profiles up ON u.id = up.user_id
LEFT JOIN posts p ON u.id = p.user_id
WHERE u.username = 'new_user'
GROUP BY u.id, up.bio, up.website, up.location;

-- new_user has no profile and no posts
-- Without COALESCE, posts would be NULL and crash your React app!


-- ====================================
-- PROBLEM 5: Dashboard Stats
-- API Endpoint: GET /api/dashboard (User's dashboard)
-- ====================================

-- Get comprehensive user stats for their dashboard
-- WITHOUT proper NULL handling

SELECT
    u.id,
    u.username,
    COUNT(p.id) AS total_posts,
    jsonb_agg(
        jsonb_build_object(
            'id', p.id,
            'title', p.title,
            'published', p.published
        )
    ) AS recent_posts
FROM users u
LEFT JOIN posts p ON u.id = p.user_id
WHERE u.username = 'new_user'
GROUP BY u.id;

-- new_user has 0 posts BUT recent_posts = NULL (breaks React!)


-- ====================================
-- SOLUTION 5: Complete Dashboard Query
-- ====================================

SELECT
    u.id,
    u.username,
    u.email,
    u.avatar_url,
    u.created_at AS member_since,
    -- Post stats
    COUNT(DISTINCT p.id) AS total_posts,
    COUNT(DISTINCT p.id) FILTER (WHERE p.published = true) AS published_posts,
    COUNT(DISTINCT p.id) FILTER (WHERE p.published = false) AS draft_posts,
    -- Recent posts array
    COALESCE(
        jsonb_agg(
            DISTINCT jsonb_build_object(
                'id', p.id,
                'title', p.title,
                'slug', p.slug,
                'published', p.published,
                'created_at', p.created_at
            ) ORDER BY jsonb_build_object(
                'id', p.id,
                'title', p.title,
                'slug', p.slug,
                'published', p.published,
                'created_at', p.created_at
            ) DESC
        ) FILTER (WHERE p.id IS NOT NULL),
        '[]'::jsonb
    ) AS recent_posts,
    -- Comments received on user's posts
    COUNT(DISTINCT c.id) AS total_comments_received,
    -- Likes received on user's posts
    COUNT(DISTINCT l.id) AS total_likes_received
FROM users u
LEFT JOIN posts p ON u.id = p.user_id
LEFT JOIN comments c ON p.id = c.post_id
LEFT JOIN likes l ON p.id = l.post_id
WHERE u.username = 'new_user'
GROUP BY u.id;

-- Perfect! All counts are 0, recent_posts is [], no crashes ✅


-- ====================================
-- ADVANCED: Feed with Likes Status
-- API Endpoint: GET /api/feed (for logged-in user)
-- ====================================

-- Get posts with whether the current user has liked them
-- This is SUPER common in social apps

-- Set current user (in real app, this comes from your auth session)
SET app.current_user_id = '2';  -- Logged in as sarah_codes

SELECT
    p.id,
    p.title,
    p.slug,
    jsonb_build_object(
        'username', u.username,
        'avatar', u.avatar_url
    ) AS author,
    -- Comment count
    COUNT(DISTINCT c.id) AS comment_count,
    -- Like count
    COUNT(DISTINCT l.id) AS like_count,
    -- Has current user liked this post? (for showing filled/empty heart icon)
    BOOL_OR(l.user_id = current_setting('app.current_user_id')::INTEGER) AS has_liked,
    -- All users who liked (for showing "Liked by X, Y, and 3 others")
    COALESCE(
        jsonb_agg(
            DISTINCT jsonb_build_object(
                'username', lu.username,
                'avatar', lu.avatar_url
            ) ORDER BY jsonb_build_object(
                'username', lu.username,
                'avatar', lu.avatar_url
            )
        ) FILTER (WHERE l.id IS NOT NULL),
        '[]'::jsonb
    ) AS liked_by
FROM posts p
JOIN users u ON p.user_id = u.id
LEFT JOIN comments c ON p.id = c.post_id
LEFT JOIN likes l ON p.id = l.post_id
LEFT JOIN users lu ON l.user_id = lu.id
WHERE p.published = true
GROUP BY p.id, u.username, u.avatar_url
ORDER BY p.created_at DESC
LIMIT 10;

RESET app.current_user_id;


-- ====================================
-- PRACTICE EXERCISES
-- ====================================

-- These are real-world API endpoints you'll build in MERN/Next.js!

-- 1. GET /api/users (User list with post count)
--    Get all users with username, email, and their posts as an array
--    Handle users with no posts (return empty array)
--    HINT: Similar to Problem 1

-- 2. GET /api/posts/[id]/commenters (Who commented on this post?)
--    Get a specific post with an array of unique usernames who commented
--    Handle posts with no comments (return empty array)
--    HINT: Use DISTINCT in jsonb_agg

-- 3. GET /api/users/[username]/stats (User statistics page)
--    Get user with:
--    - Total posts count
--    - Total comments they've written (across all posts)
--    - Array of posts they've commented on (with post title)
--    Handle users who haven't commented anywhere

-- 4. GET /api/posts/trending (Posts sorted by engagement)
--    Get published posts with:
--    - Like count
--    - Comment count
--    - Total engagement (likes + comments)
--    - Array of recent comments (last 3, newest first)
--    Handle posts with no engagement
--    HINT: Use LIMIT in jsonb_agg subquery


-- ====================================
-- ANSWER KEY (Don't peek until you try!)
-- ====================================

-- Answer 1:
-- SELECT
--     u.id,
--     u.username,
--     u.email,
--     u.avatar_url,
--     COUNT(p.id) AS post_count,
--     COALESCE(
--         jsonb_agg(
--             jsonb_build_object(
--                 'id', p.id,
--                 'title', p.title,
--                 'slug', p.slug
--             ) ORDER BY p.created_at DESC
--         ) FILTER (WHERE p.id IS NOT NULL),
--         '[]'::jsonb
--     ) AS posts
-- FROM users u
-- LEFT JOIN posts p ON u.id = p.user_id
-- GROUP BY u.id
-- ORDER BY u.username;

-- Answer 2:
-- SELECT
--     p.id,
--     p.title,
--     p.slug,
--     COALESCE(
--         jsonb_agg(DISTINCT u.username ORDER BY u.username) FILTER (WHERE c.id IS NOT NULL),
--         '[]'::jsonb
--     ) AS commenters
-- FROM posts p
-- LEFT JOIN comments c ON p.id = c.post_id
-- LEFT JOIN users u ON c.user_id = u.id
-- WHERE p.id = 1
-- GROUP BY p.id;

-- Answer 3:
-- SELECT
--     u.id,
--     u.username,
--     COUNT(DISTINCT p.id) AS total_posts,
--     COUNT(DISTINCT c.id) AS total_comments_written,
--     COALESCE(
--         jsonb_agg(
--             DISTINCT jsonb_build_object(
--                 'post_id', cp.id,
--                 'post_title', cp.title,
--                 'post_slug', cp.slug
--             ) ORDER BY jsonb_build_object(
--                 'post_id', cp.id,
--                 'post_title', cp.title,
--                 'post_slug', cp.slug
--             )
--         ) FILTER (WHERE c.id IS NOT NULL),
--         '[]'::jsonb
--     ) AS commented_on_posts
-- FROM users u
-- LEFT JOIN posts p ON u.id = p.user_id
-- LEFT JOIN comments c ON u.id = c.user_id
-- LEFT JOIN posts cp ON c.post_id = cp.id
-- WHERE u.username = 'sarah_codes'
-- GROUP BY u.id;

-- Answer 4:
-- SELECT
--     p.id,
--     p.title,
--     p.slug,
--     COUNT(DISTINCT l.id) AS like_count,
--     COUNT(DISTINCT c.id) AS comment_count,
--     COUNT(DISTINCT l.id) + COUNT(DISTINCT c.id) AS total_engagement,
--     COALESCE(
--         jsonb_agg(
--             jsonb_build_object(
--                 'username', u.username,
--                 'content', c.content,
--                 'created_at', c.created_at
--             ) ORDER BY c.created_at DESC
--         ) FILTER (WHERE c.id IS NOT NULL),
--         '[]'::jsonb
--     ) AS recent_comments
-- FROM posts p
-- LEFT JOIN likes l ON p.id = l.post_id
-- LEFT JOIN comments c ON p.id = c.post_id
-- LEFT JOIN users u ON c.user_id = u.id
-- WHERE p.published = true
-- GROUP BY p.id
-- ORDER BY total_engagement DESC
-- LIMIT 10;


-- ====================================
-- KEY PATTERNS FOR MERN/NEXT.JS DEVELOPERS
-- ====================================

/*
1. ALWAYS use this pattern for arrays in your API responses:
   COALESCE(
       jsonb_agg(...) FILTER (WHERE id IS NOT NULL),
       '[]'::jsonb
   )

   Why? React's .map() crashes on NULL, but works with empty array []

2. Use LEFT JOIN when relationships are optional:
   - Users might not have posts
   - Posts might not have comments
   - Products might not have reviews

3. FILTER on the primary key (e.g., p.id, c.id)
   NOT on other columns

4. Prefer jsonb over json:
   - jsonb_agg (faster, better for indexing)
   - '[]'::jsonb as the fallback

5. Common Next.js API patterns:

   // Feed/List pages
   GET /api/posts → all posts with comment counts

   // Detail pages
   GET /api/posts/[slug] → single post with full comments

   // User profiles
   GET /api/users/[username] → user with their posts

   // Dashboard
   GET /api/dashboard → current user's stats + recent activity

6. Always test with "empty" data:
   - New users with no posts
   - Posts with no comments
   - Users with no profile info

7. Combine aggregates safely:
   COUNT(DISTINCT c.id) AS comment_count,
   COUNT(DISTINCT l.id) AS like_count,
   COALESCE(jsonb_agg(...), '[]'::jsonb) AS items

8. Use ORDER BY inside jsonb_agg for sorted results:
   jsonb_agg(...) ORDER BY created_at DESC
*/


-- ====================================
-- REAL-WORLD NEXT.JS API ROUTE EXAMPLE
-- ====================================

/*
// pages/api/posts/[slug].ts
import { query } from '@/lib/db'

export default async function handler(req, res) {
  const { slug } = req.query

  const result = await query(`
    SELECT
      p.id,
      p.title,
      p.content,
      jsonb_build_object(
        'username', u.username,
        'avatar', u.avatar_url
      ) AS author,
      COALESCE(
        jsonb_agg(
          jsonb_build_object(
            'id', c.id,
            'content', c.content,
            'username', cu.username
          ) ORDER BY c.created_at ASC
        ) FILTER (WHERE c.id IS NOT NULL),
        '[]'::jsonb
      ) AS comments
    FROM posts p
    JOIN users u ON p.user_id = u.id
    LEFT JOIN comments c ON p.id = c.post_id
    LEFT JOIN users cu ON c.user_id = cu.id
    WHERE p.slug = $1 AND p.published = true
    GROUP BY p.id, u.username, u.avatar_url
  `, [slug])

  res.json(result.rows[0])
}

// In your React component, this ALWAYS works:
{post.comments.map(comment => (
  <Comment key={comment.id} {...comment} />
))}
// No need to check if comments is null! 🎉
*/


-- ====================================
-- DEBUGGING TIPS FOR REACT DEVELOPERS
-- ====================================

-- If your React app crashes with "Cannot read property 'map' of null":
-- 1. Check your SQL - is there a jsonb_agg without COALESCE?
-- 2. Are you using LEFT JOIN for optional relationships?
-- 3. Did you add FILTER (WHERE id IS NOT NULL)?

-- To debug, run your query with a "new" user/post/item:
-- SELECT * FROM users WHERE username = 'new_user';
-- Check if arrays are [] (good) or NULL (bad)

-- Quick test:
-- 1. Create a new user with no posts
-- 2. Run your API query
-- 3. If posts is NULL instead of [], add COALESCE!


-- ====================================
-- PERFORMANCE TIPS
-- ====================================

/*
1. Add indexes on foreign keys:
   CREATE INDEX idx_posts_user_id ON posts(user_id);
   CREATE INDEX idx_comments_post_id ON comments(post_id);
   CREATE INDEX idx_likes_post_id ON likes(post_id);

2. Use LIMIT for feeds:
   LIMIT 20 OFFSET $1  (for pagination)

3. For "infinite scroll", use cursor-based pagination:
   WHERE p.id < $1  (cursor = last post ID)
   ORDER BY p.id DESC
   LIMIT 20

4. Consider materialized views for expensive aggregations:
   CREATE MATERIALIZED VIEW post_stats AS
   SELECT post_id, COUNT(*) as comment_count
   FROM comments
   GROUP BY post_id;

5. Use COUNT(DISTINCT) carefully - can be slow on large tables
*/
