/* 
 📚 STAGE 28: SELF-REFERENCING RELATIONSHIPS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Self-Reference  A table linking      Used to model recursive structures like 
                 to itself.           management chains or folder trees.
 
 Parent ID       The supervisor_id    A Foreign Key that points to the 
                                      Primary Key (id) of the same table.
 =========================================================================
 */

-- =========================================================================
-- THE RECURSIVE CONSTRUCT (SQL Syntax)
-- =========================================================================
CREATE TABLE employees (
  id SERIAL PRIMARY KEY, 
  first_name VARCHAR(300) NOT NULL,
  last_name VARCHAR(300) NOT NULL,
  
  -- 💊 THE SELF-REFERENCE:
  -- This column points back to the 'id' in THIS table.
  -- ON DELETE SET NULL: If a boss is deleted, the employee doesn't vanish;
  -- they just become "Bossless" in the simulation.
  supervisor_id INT REFERENCES employees(id) ON DELETE SET NULL
);

-- =========================================================================
-- 🧠 THE "RED PILL" WHY:
-- =========================================================================

-- 💊 THE UNIFORM DNA:
-- Why not a separate "Managers" table? Because managers ARE employees. 
-- By using a self-reference, you keep the "Genetic Code" simple. 
-- One table can represent an infinite corporate ladder.

-- 💊 THE TOP OF THE PYRAMID:
-- The CEO will have a 'NULL' supervisor_id. They are the root of 
-- the simulation.

-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP:
-- =========================================================================
-- "I implemented a **Recursive Self-Referencing Relationship** to manage the 
-- organizational hierarchy. By tethering the `supervisor_id` to the table's 
-- own Primary Key, I created a **Unfied Entity Model** that supports 
-- multi-level management depth without the overhead of redundant tables, 
-- ensuring the simulation remains normalized and scalable."
-- =========================================================================