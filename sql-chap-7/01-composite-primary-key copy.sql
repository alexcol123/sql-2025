/* 
 📚 STAGE 25: COMPOSITE PRIMARY KEYS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Surrogate Key   'id SERIAL'          A "fake" ID. Easy for ORMs, but adds 
                                      overhead and allows duplicate links.
 
 Composite Key   Multi-column PK      Uses the data itself (the two FKs) 
                                      as the unique ID. Forces 100% integrity.
 =========================================================================
 */

-- 💊 THE PERFORMANCE PILL:
-- A Composite Key automatically creates an index on both columns. 
-- In 'The Iron Bid', using a Composite Key on 'user_id' and 'item_id' 
-- in the 'favorites' table ensures a user only favorites an item once.

-- 💊 THE PRISMA WARNING:
-- If you use Composite Keys, in your Prisma schema you must use:
-- @@id([employee_id, project_id]) 
-- Instead of @id on a single field.

-- =========================================================================
-- THE ARCHITECT'S GUIDE TO IDENTITY SELECTION
-- =========================================================================

-- 💊 USE COMPOSITE KEYS WHEN:
-- 1. It's a Many-to-Many junction with no children.
-- 2. You want to physically prevent duplicate relationships.
-- 3. You are building a versioning or multi-tenant system.

-- 💊 USE SURROGATE KEYS (SERIAL) WHEN:
-- 1. It's a primary "Human" or "Object" entity (User, Team, Product).
-- 2. The table will be a parent to other tables (to keep FKs simple).
-- 3. You are using a legacy "Blue Pill" ORM that doesn't handle composite keys well.

-- =========================================================================
-- THE CORRECTED CONSTRUCT (SQL Syntax)
-- =========================================================================
CREATE TABLE projects_employees (
  -- id SERIAL PRIMARY KEY, -- 💊 ARCHITECT NOTE: Removed surrogate ID
  employee_id INT REFERENCES employees (id) ON DELETE CASCADE,
  project_id INT REFERENCES projects (id) ON DELETE CASCADE,
  
  -- 💊 THE COMPOSITE PRIMARY KEY (Must be its own line)
  PRIMARY KEY (employee_id, project_id)
);

-- =========================================================================
-- THE MOFO INTERVIEW MESSAGE
-- =========================================================================
-- "I purposefully avoided surrogate keys for my Many-to-Many junctions. 
-- By implementing Composite Primary Keys, I ensured that the relationship 
-- itself is the unique identifier. This enforces the business logic at the 
-- schema level and creates a more efficient B-Tree Index for our relational 
-- traces, which is critical for maintaining low latency when the simulation scales."