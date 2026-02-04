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
-- 🥋 PATTERN: THE DEEP AGGREGATION (THE MANY INTO ONE)
-- =========================================================================
-- DESCRIPTION:
-- This pattern is the "Martial Arts Move" used to collapse a 3-tier 
-- relational hierarchy (Country -> Author -> Books) into a single row.
-- It avoids the "Join Explosion" by using correlated sub-aggregations. 
-- It is designed for high-performance dashboards that need nested data 
-- in one single trip to the database.
-- =========================================================================
-- 1. THE SQL BLUEPRINT (THE CODE)
-- =========================================================================
SELECT -- [STEP 1: THE ROOT] --------------------------------------------------
  a.country,
  COUNT(DISTINCT b.book_id) as total_books_in_country,
  SUM(b.price) as total_inventory_value,
  -- [STEP 2: THE AUTHOR LIST] -------------------------------------------
  jsonb_agg(
    DISTINCT -- [STEP 3: THE AUTHOR BOX] ----------------------------------------
    jsonb_build_object(
      'author_name',
      a.name,
      -- [STEP 4: THE NESTED BOOK LIST] ------------------------------
      'high_rated_books',
      (
        SELECT jsonb_agg(
            -- [STEP 5: THE BOOK DETAILS] --------------------------
            jsonb_build_object(
              'title',
              b_inner.title,
              'avg_rating',
              (
                SELECT ROUND(AVG(rating), 2)
                FROM book_reviews br
                WHERE br.book_id = b_inner.book_id
              )
            )
          )
        FROM books AS b_inner
        WHERE b_inner.author_id = a.author_id -- [STEP 6: THE SECURITY GATE] -----------------------------
          AND (
            SELECT AVG(rating)
            FROM book_reviews
            WHERE book_id = b_inner.book_id
          ) >= 4.0
      )
    )
  ) as authors_data
FROM authors as a
  LEFT JOIN books as b ON a.author_id = b.author_id
GROUP BY a.country;
-- 2. THE JSON STEPS (MATCHING THE CODE)
-- =========================================================================
/*
 {
 "country": "...",           -- [MATCHES STEP 1: The Root Identity]
 "total_books...": 0,        -- [MATCHES STEP 1: The Flat Metrics]
 
 "authors_data": [           -- [MATCHES STEP 2: The Aggregated Array [ ]]
 {                         -- [MATCHES STEP 3: The Author Object { }]
 "author_name": "...",
 
 "high_rated_books": [   -- [MATCHES STEP 4: The Nested Array [ ]]
 {                     -- [MATCHES STEP 5: The Book Object { }]
 "title": "...",
 "avg_rating": 0.0
 }                     -- [STEP 6: Security Gate prevents low ratings here]
 ]
 }
 ]
 }
 */
-- 3. THE RESPONSE OBJECT (SAMPLE DATA)
-- =========================================================================
-- [
--   {
--     "country": "UK",
--     "total_books_in_country": 3,
--     "total_inventory_value": 47.97,
--     "authors_data": [
--       {
--         "author_name": "George Orwell",
--         "high_rated_books": [
--           { "title": "1984", "avg_rating": 4.5 },
--           { "title": "Animal Farm", "avg_rating": 4.0 }
--         ]
--       },
--       {
--         "author_name": "J.K. Rowling",
--         "high_rated_books": [
--           { "title": "Harry Potter", "avg_rating": 4.67 }
--         ]
--       }
--     ]
--   }
-- ]