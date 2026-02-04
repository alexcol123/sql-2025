-- -- 1. JUST THE BOX (Singleton)
-- -- "I just want one thing labeled."
-- -- jsonb_build_object = THIS CREATES AN OBJECT
-- SELECT jsonb_build_object('id', 1, 'name', 'Zion');
-- -- Output: {"id": 1, "name": "Zion"}


-- -- 2. JUST THE LIST (Simple Aggregation)
-- -- "I want a pile of things."
-- -- jsonb_agg = THIS CREATES AN ARRAY
-- SELECT jsonb_agg(name) FROM authors;
-- -- Output: ["Orwell", "Rowling"]


-- -- 3. THE LIST OF BOXES (Deep Aggregation)
-- -- "I want a pile of labeled things."
-- -- jsonb_agg(jsonb_build_object) = THIS CREATES AN ARRAY OF OBJECTS
-- SELECT jsonb_agg(jsonb_build_object('name', name)) FROM authors;
-- -- Output: [{"name": "Orwell"}, {"name": "Rowling"}]


-- =========================================================================
--  Shape          Code Gateway         The "Red Pill" Reality
--  ----------     -------              ---------------------
--  1. THE BOX     build_object         A single set of labeled data. { }
--  2. THE LIST    agg                  A collection of raw values. [ ]
--  3. THE STACK   agg(build_object)    A collection of labeled boxes. [ { }, { } ]
--  =========================================================================
--  =========================================================================
--  =========================================================================




-- =========================================================================
-- 🥋 PATTERN: THE SINGLETON SEARCH (THE SEARCH FOR THE ONE)
-- =========================================================================
-- DESCRIPTION:
-- This pattern is the "Surgical Strike." It is used when a "One-to-Many" 
-- relationship exists (Book -> many Reviews), but you only want to 
-- retrieve the absolute BEST record. It avoids unnecessary arrays by 
-- returning a single object { } instead of a list [ ].
-- =========================================================================
-- 1. THE SQL BLUEPRINT (THE CODE)
-- =========================================================================
SELECT -- [STEP 1: THE ROOT] --------------------------------------------------
  b.title as book_title,
  a.name as author_name,
  -- [STEP 2: THE SINGLETON SUB-SIMULATION] ------------------------------
  (
    SELECT -- [STEP 3: THE TOP BOX] ---------------------------------------
      jsonb_build_object(
        'reviewer',
        br.reviewer_name,
        'rating',
        br.rating,
        'comment',
        br.comment
      )
    FROM book_reviews br
    WHERE br.book_id = b.book_id -- [STEP 4: THE RANKING LOGIC] -------------------------------------
    ORDER BY br.rating DESC,
      br.review_id DESC -- [STEP 5: THE SINGLETON CONSTRAINT] ------------------------------
    LIMIT 1
  ) as top_review
FROM books b
  JOIN authors a ON b.author_id = a.author_id;
-- 2. THE JSON STEPS (MATCHING THE CODE)
-- =========================================================================
/*
 {
 "book_title": "...",      -- [MATCHES STEP 1: Primary Identity]
 "author_name": "...",     -- [MATCHES STEP 1: Related Identity]
 
 "top_review": {           -- [MATCHES STEP 2: The Singleton Output]
 -- [Note: No [ ] brackets; this is a direct BOX]
 
 "reviewer": "...",      -- [MATCHES STEP 3: The Specific Box Details]
 "rating": 5,
 "comment": "..."
 
 -- [STEP 4 & 5: Sorting/Limit logic ensured 
 --  only the #1 record exists in this Box]
 }
 }
 */
-- 3. THE RESPONSE OBJECT (SAMPLE DATA)
-- =========================================================================
-- [
--   {
--     "book_title": "1984",
--     "author_name": "George Orwell",
--     "top_review": {
--       "reviewer": "David",
--       "rating": 5,
--       "comment": "Dystopian masterpiece"
--     }
--   },
--   {
--     "book_title": "Harry Potter",
--     "author_name": "J.K. Rowling",
--     "top_review": {
--       "reviewer": "Alice",
--       "rating": 5,
--       "comment": "Amazing book!"
--     }
--   }
-- ]