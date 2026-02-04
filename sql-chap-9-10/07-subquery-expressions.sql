-- -- -- crete tables
-- -- CREATE TABLE customers(
-- --     -- for mysql use this code
-- --     -- id INT PRIMARY KEY AUTO_INCREMENT,
-- --     -- for postgresql use this code
-- --    id SERIAL PRIMARY KEY,
-- --     first_name VARCHAR(200),
-- --     last_name VARCHAR(200),
-- --     email VARCHAR(200)
-- -- );
-- -- CREATE TABLE orders(
-- --     -- for mysql use this code
-- --     -- id INT PRIMARY KEY AUTO_INCREMENT,
-- --     -- for postgresql use this code
-- --   id SERIAL PRIMARY KEY,
-- --     amount_billed NUMERIC(5, 2),
-- --     customer_id INT REFERENCES customers
-- -- );
-- -- SELECT first_name,
-- --   last_name
-- -- FROM customers
-- -- WHERE email = 'max@test.com'
-- --

-- -- seed tables 
-- -- INSERT INTO customers(
-- --     first_name,
-- --     last_name,
-- --     email
-- -- )
-- -- VALUES(
-- --     'Max',
-- --     'Schwarz',
-- --     'max@test.com'
-- -- ),(
-- --     'Manu',
-- --     'Lorenz',
-- --     'manu@test.com'
-- -- ),(
-- --     'Julia',
-- --     'Meyers',
-- --     'juli@test.com'
-- -- );
-- -- INSERT INTO orders(
-- --    amount_billed,
-- --    customer_id 
-- -- )
-- -- VALUES(
-- --     48.99,
-- --     1
-- -- ), (
-- --     27.45,
-- --     2
-- -- ), (
-- --     19.49,
-- --     1
-- -- ), (
-- --     8.49,
-- --     3
-- -- );
-- -- end of seed 
-- -- SELECT * from  customers
-- --
-- /* 
--  📚 STAGE 52: LOGICAL VERIFICATION
--  =========================================================================
--  Keyword         Role                 The "Red Pill" Reality
--  ----------      -------              ---------------------
--  EXISTS          Presence Check       Returns TRUE if the subquery returns 
--                                       at least one row. 
 
--  Short-Circuit   Optimization         As soon as Postgres finds ONE match, 
--                                       it stops searching. (VERY FAST).

--  Correlated      The Tether           The inner query "looks back" at the 
--  Subquery                             outer table (e.g., WHERE o.customer_id = c.id).
--  =========================================================================
-- */

-- -- =========================================================================
-- -- 1. THE SIMPLE BOOLEAN CHECK (Scalar)
-- -- =========================================================================
-- -- 🎯 THE SCANNER: Does a user with this email even exist?
-- -- Result: Returns 't' (True) or 'f' (False). 
-- -- This is perfect for Next.js "Email already in use" checks.

-- SELECT EXISTS(
--   SELECT 1 FROM customers WHERE email = 'max@test.com'
-- );


-- -- =========================================================================
-- -- 2. THE CORRELATED TETHER (Filtering)
-- -- =========================================================================
-- -- 🎯 THE MISSION: Find all Orders belonging to 'Max'.
-- -- 💊 THE REALIZATION: For every row in 'orders', the database runs 
-- -- the 'EXISTS' check. If it finds a matching customer with that email, 
-- -- the order survives the filter.

-- SELECT id
-- FROM orders AS o
-- WHERE EXISTS(
--     SELECT c.id
--     FROM customers AS c
--     WHERE o.customer_id = c.id -- 🔗 The Link back to the outer table
--       AND c.email = 'max@test.com'
-- );

-- -- Note: The inner SELECT can be 'SELECT 1' or 'SELECT id'. 
-- -- It doesn't matter WHAT you select inside EXISTS, only if a row is found.


-- Find all customers who have NEVER placed an order
-- SELECT first_name FROM customers c
-- WHERE NOT EXISTS (
--     SELECT 1 FROM orders o WHERE o.customer_id = c.id
-- );


-- "In the Matrix, SELECT 1 is the ultimate signal of efficiency. It tells the Architect: 'I don't care about the data inside the record; I only care that the record exists.'" 🕶️
-- When you use SELECT 1, you are telling the database to return a literal constant (the number 1) instead of fetching actual data from the columns.
-- 1. The Junior vs. Architect Mindset
-- The Junior Way: SELECT * FROM users WHERE email = 'neo@matrix.com'
-- The Glitch: The database has to look up the ID, the Name, the Email, and the CreatedAt date just to tell you the person is there. You are wasting bandwidth and CPU cycles.
-- The Architect Way: SELECT 1 FROM users WHERE email = 'neo@matrix.com'
-- The Reality: The engine finds the row and immediately spits out a 1. It never touches the other columns. It is a "Low-Payload" check.
-- 2. When to use SELECT 1
-- A. Inside an EXISTS Check (The most common use)
-- As we saw in Stage 52, EXISTS only cares if a row is returned. It doesn't care what is in the row.
-- code
-- SQL
SELECT EXISTS (
  SELECT 1 FROM customers WHERE id = 2
);


/* 
 📚 STAGE 52.5: THE LOGIC OF THE CONSTANT (SELECT 1)
 =========================================================================
 "In the Matrix, SELECT 1 is the ultimate signal of efficiency. It tells 
 the Architect: 'I don't care about the data inside the record; I only 
 care that the record exists.'" 🕶️

 Concept         Role                 The "Red Pill" Reality
 ----------      -------              ---------------------
 Junior Way      SELECT *             Fetches all columns (ID, Name, Date). 
                                      A "Blue Pill" waste of bandwidth.

 Architect Way   SELECT 1             Returns a literal constant. Bypasses 
                                      the columns. A "Low-Payload" check.
 =========================================================================
*/

-- =========================================================================
-- 1. THE SIMPLE BOOLEAN CHECK (Scalar)
-- =========================================================================
-- 🎯 THE SCANNER: Does a user with this email even exist?
-- This is perfect for Next.js "Email already in use" checks.
SELECT EXISTS(
  SELECT 1 FROM customers WHERE email = 'max@test.com'
);


-- =========================================================================
-- 2. THE CORRELATED TETHER (Filtering)
-- =========================================================================
-- 🎯 THE MISSION: Find all Orders belonging to 'Max'.
-- 💊 THE REALIZATION: For every row in 'orders', the database runs 
-- the 'EXISTS' check. If it finds a matching row, the outer row is kept.

SELECT id
FROM orders AS o
WHERE EXISTS(
    SELECT 1                         -- 🛡️ We only need a '1' to prove existence
    FROM customers AS c
    WHERE o.customer_id = c.id      -- 🔗 The Link back to the outer table
      AND c.email = 'max@test.com'
);


-- =========================================================================
-- 3. THE "AUDIT" MOVE (Finding Orphans)
-- =========================================================================
-- 🎯 THE GHOST HUNTER: Find all customers who have NEVER placed an order.
SELECT first_name FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.id
);


-- =========================================================================
-- 4. WHEN TO USE SELECT 1
-- =========================================================================
-- A. Inside an EXISTS Check: As shown above, the most common usage.
-- B. Heartbeat: To check if the DB is alive: 'SELECT 1;'
-- C. Conditional Inserts: "Insert only if not already present."

SELECT EXISTS (
  SELECT 1 FROM customers WHERE id = 2
);


/*
 💡 PORTFOLIO "MOFO" TIP:
 "I utilize Constant Projection (using SELECT 1) within my existence checks 
 to maintain high SQL Readability. By avoiding unnecessary column references 
 in subqueries, I communicate the intent of the operation—logical 
 verification—without cluttering the Execution Plan with irrelevant 
 data points. This is a signature of a performance-first architecture."
 =========================================================================
*/