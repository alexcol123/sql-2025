-- /* 
--  📚 MASTER LOG: THE EVENT ENGINE
--  =========================================================================
--  PROJECT GOAL: 
--  Manifest a high-integrity simulation for managing physical gatherings. 
 
--  THE LAWS OF PHYSICS (Constraints):
--  - Name Length: Must be > 5 characters to ensure data quality.
--  - Capacity: Must be > 0 (You cannot host an event for zero people).
--  - Age Guard: Must be > 0 (The simulation requires a valid life-stage).
--  =========================================================================
-- */

-- -- =========================================================================
-- -- STEP 1: MANIFEST THE VAULT
-- -- =========================================================================
-- -- CREATE DATABASE my_events;


-- -- =========================================================================
-- -- STEP 2: THE DNA CONSTRUCT (Table Creation)
-- -- =========================================================================
-- -- 💊 RED PILL: We use CHECK constraints to act as a permanent firewall,
-- -- ensuring business logic is enforced at the Data Layer.

-- CREATE TABLE IF NOT EXISTS events (
--   id SERIAL PRIMARY KEY,
--   name VARCHAR(300) NOT NULL CHECK (LENGTH(name) > 5),
--   date_planned TIMESTAMP NOT NULL,
--   image VARCHAR(300),
--   description TEXT NOT NULL,
--   max_participants INT CHECK (max_participants > 0),
--   min_age INT CHECK (min_age > 0)
-- );


-- -- =========================================================================
-- -- STEP 3: DATA MANIFESTATION (Insertion)
-- -- =========================================================================
-- -- 🎯 THE GOAL: Populate the simulation with initial events.
-- INSERT INTO events (
--     name, 
--     date_planned, 
--     description, 
--     max_participants, 
--     min_age
--   )
-- VALUES (
--     'A first event', 
--     '2022-10-29 16:30:00', 
--     'This is the description of this first event.',
--     20,
--     18
--   ),
--   (
--     'A second event', 
--     '2022-05-20 12:30:00', 
--     'This is the description of this second event.',
--     10,
--     22
--   );


-- -- =========================================================================
-- -- STEP 4: X-RAY VISION (Querying)
-- -- =========================================================================
-- -- 🎯 THE GOAL: View specific slices of reality.
-- SELECT * FROM events;



-- -- =========================================================================
-- -- STEP 5: RESHAPING REALITY (Update & Delete)
-- -- =========================================================================
-- -- 🛡️ THE BOUNCER: Always use a WHERE clause. Without it, you destroy 
-- -- the entire simulation's data.

-- -- 🎯 MUTATION: Lowering the age barrier for Event #1.
-- UPDATE events
-- SET min_age = 16
-- WHERE id = 1;

-- -- 🎯 ERASURE: Removing Event #1 from existence.
-- DELETE FROM events
-- WHERE id = 1;


-- -- =========================================================================
-- -- 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
-- -- =========================================================================
-- -- "I implemented **Domain Integrity** at the schema level using PostgreSQL 
-- -- CHECK constraints. By enforcing rules like minimum name length and 
-- -- positive numeric boundaries (Age/Capacity) within the database DNA, 
-- -- I ensured that the simulation remains robust even if the application 
-- -- layer bypasses validation. This 'Database-First' approach creates an 
-- -- unbreakable Source of Truth for the Event Engine."
-- -- =========================================================================


-- filter  with WHERE

--SELECT * from events WHERE date_planned >='2020-06-01'

-- filter with WHERE , AND (and both must be true)
--SELECT * from events WHERE date_planned >='2020-06-01' AND min_age =20;



-- filter with WHERE , OR (or only one must be true)
--SELECT * from events WHERE date_planned >='2020-06-01' OR min_age =20


-- order (default asc,  can add DESC to do desending)
--SELECT * FROM events ORDER BY id DESC


--- add more data  
CREATE TABLE cities (
  name VARCHAR(200) PRIMARY KEY
);

CREATE TABLE locations (
  id INT PRIMARY KEY AUTO_INCREMENT, -- MySQL
  -- id SERIAL PRIMARY KEY, -- Postgresl
  title VARCHAR(300),
  street VARCHAR(300) NOT NULL,
  house_number VARCHAR(10) NOT NULL,
  postal_code VARCHAR(5) NOT NULL,
  city_name VARCHAR(200) REFERENCES cities ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE events (
  id INT PRIMARY KEY AUTO_INCREMENT, -- MySQL
  -- id SERIAL PRIMARY KEY, -- Postgresl
  name VARCHAR(300) NOT NULL CHECK (LENGTH(name) > 5),
  date_planned TIMESTAMP NOT NULL,
  image VARCHAR(300),
  description TEXT NOT NULL,
  max_participants INT CHECK (max_participants > 0),
  min_age INT CHECK (min_age > 0),
  location_id INT REFERENCES locations ON DELETE CASCADE
);