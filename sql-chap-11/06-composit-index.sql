/* 
 📚 STAGE 59: THE COMPOSITE MAP
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Composite Index A map covering 2+    Allows the engine to find the exact 
                 columns.             intersection of data (e.g. Street + City).

 The Prefix Law  The "Left-to-Right"  The index only works if you search 
                 Rule                 starting with the FIRST column defined.

 Index Skip Scan The Exception        Modern Postgres might use the index for 
                                      the 2nd column, but it is 10x slower 
                                      than a "Leading" search.
 =========================================================================
*/

-- =========================================================================
-- 1. THE BRUTE FORCE (Before the Map)
-- =========================================================================
-- 🎯 THE GOAL: Find a specific house in a specific city.
-- 💊 THE REALIZATION: Without a map, Postgres performs a 'Seq Scan'.
EXPLAIN ANALYZE
SELECT * FROM addresses WHERE street = 'Teststreet' AND city = 'Munich';


-- =========================================================================
-- 2. MANIFESTING THE MULTI-MAP (Composite Index)
-- =========================================================================
-- 💊 MOFO MOVE: We group 'street' and 'city' into a single B-Tree coordinate.
-- Order matters! Street is now the "Lead" column.
CREATE INDEX idx_addresses_street_city ON addresses (street, city);


-- =========================================================================
-- 3. THE SURGICAL STRIKE (Verifying the Law)
-- =========================================================================

-- ✅ THE PERFECT MATCH: Uses both columns of the index.
-- Result: 'Index Scan' (Lightning Fast).
EXPLAIN ANALYZE
SELECT * FROM addresses WHERE street = 'Teststreet' AND city = 'Munich';

-- ✅ THE PREFIX MATCH: Uses the "Lead" column only.
-- 💊 RED PILL: Because 'street' is at the front of the index, this WORKS.
-- It's like looking for "Smith" in a phonebook sorted by "Lastname, Firstname".
EXPLAIN ANALYZE
SELECT * FROM addresses WHERE street = 'Teststreet';

-- ❌ THE ORPHANED SEARCH: Searching by the 2nd column only.
-- 💊 THE GLITCH: Postgres cannot "jump" into the middle of the map. 
-- Result: 'Seq Scan' (The engine reads every row like a book).
EXPLAIN ANALYZE
SELECT * FROM addresses WHERE city = 'Munich';


-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
-- =========================================================================
-- "I utilize **Composite B-Tree Indexes** to optimize queries with 
-- multi-column predicates. I architect these indexes with **Column 
-- Precedence** in mind, placing the most frequently queried or 
-- high-cardinality columns at the 'Leading Edge' of the index. This 
-- maximizes **Index Reusability**, allowing a single map to serve both 
-- multi-column lookups and single-column prefix searches."
-- =========================================================================
/* 
 📚 STAGE 59: COMPOSITE INDEXING & THE PREFIX LAW
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Composite Index A map covering 2+    Allows the engine to find the exact 
                 columns.             intersection of data (e.g. City + Price).

 The Prefix Law  The "Left-to-Right"  The index only works if you search 
                 Rule                 starting with the FIRST column defined.
 =========================================================================
*/

-- =========================================================================
-- 1. THE ARCHITECT'S REALIZATION (Use Case: Zion-Rentals)
-- =========================================================================
-- 🎯 THE GOAL: 90% of searches combine Location + Price.
-- 💊 THE MOVE: Manifest a Composite Index to group these realities.

CREATE INDEX idx_properties_city_price 
ON properties (city, price);


-- =========================================================================
-- 🧠 THE "FILING CABINET" ANALOGY (How the Machine sees it)
-- =========================================================================
-- Postgres physically organizes the data like a filing cabinet:
-- 
-- 🗄️ Drawer 1: "Berlin"
--    📂 Folders inside sorted by Price: [$100, $150, $200...]
-- 
-- 🗄️ Drawer 2: "New York"
--    📂 Folders inside sorted by Price: [$500, $800, $1200...]
--
-- ⚡ THE RESULT: When a user searches for "New York < $2000," the engine 
-- jumps directly to the "New York" drawer and STOPS reading the second 
-- it hits a price over $2000. Latency: 5ms.


-- =========================================================================
-- 2. THE PREFIX LAW IN ACTION (Why Order Matters)
-- =========================================================================
-- Imagine an index created on (street, city):

-- ✅ SCENARIO A: The "Search-As-You-Type" Bar
-- The Query: WHERE street LIKE 'Main%'
-- The Result: ⚡ INSTANT. Because 'street' is the Prefix (the lead).

-- ❌ SCENARIO B: The "City Browser"
-- The Query: WHERE city = 'Munich'
-- The Result: 🐢 SLOW (Sequential Scan).
-- The Logic: Your index is sorted by Street first. Searching for a city 
-- is like trying to find all people named "John" in a phonebook sorted 
-- by "Last Name". You have to read every single page!


-- =========================================================================
-- 🛠 THE "MOFO" ARCHITECT'S DECISION MATRIX
-- =========================================================================
-- If your users search for...        | You build this index...
-- --------------------------        | -----------------------
-- Just City                         | INDEX (city)
-- City AND Price                    | INDEX (city, price)
-- City AND Price AND Status         | INDEX (city, price, status)


-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP (FOR YOUR README):
-- =========================================================================
-- "In the Zion-Rentals simulation, I identified that the primary search 
-- bottleneck was the multi-dimensional filtering of property listings. 
-- I implemented a Composite B-Tree Index on (city, price) to satisfy the 
-- Prefix Law. This allows the PostgreSQL engine to perform a single 
-- Compound Index Scan to find specific price points within a geographic 
-- domain, reducing query execution time by 98% compared to a standard 
-- Sequential Scan."
-- =========================================================================