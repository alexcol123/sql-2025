/* 
 📚 STAGE 26: COMPOSITE FOREIGN KEYS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Simple FK       1-Column Link        Standard tether. Points to a single ID.
                                      Easy, but lacks context in multi-tenant apps.
 
 Composite FK    Multi-Column Link    A high-security tether. Points to a 
                                      Composite Primary Key in a parent table.
                                      Ensures data stays within its "Atomic Group."
 =========================================================================
 */

-- =========================================================================
-- 1. THE PARENT: BRANCHES (Multi-Tenant Identity)
-- =========================================================================
CREATE TABLE branches (
    company_id INT,
    branch_id INT,
    name VARCHAR(255),
    -- 💊 THE ATOM: The identity is the PAIR of Company and Branch.
    PRIMARY KEY (company_id, branch_id) 
);

-- =========================================================================
-- 2. THE CHILD: EMPLOYEES (The Atomic Tether)
-- =========================================================================
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    emp_company_id INT,
    emp_branch_id INT,

    -- 💊 THE COMPOSITE FOREIGN KEY:
    -- This ensures an employee can't point to Branch 5 of Company A 
    -- if they actually belong to Company B.
    CONSTRAINT fk_branch_context
      FOREIGN KEY (emp_company_id, emp_branch_id) 
      REFERENCES branches (company_id, branch_id) 
      ON DELETE CASCADE
);

-- =========================================================================
-- 🧠 THE "RED PILL" WHY: WHY TETHER TWO COLUMNS?
-- =========================================================================

-- 💊 THE "CROSS-TENANT" GLITCH:
-- In the Blue Pill world, if you only link by 'branch_id', a hacker could 
-- change their 'company_id' but keep the 'branch_id', potentially 
-- seeing data from another company's branch.

-- 💊 THE ARCHITECT'S SHIELD:
-- By using a Composite Foreign Key, the database engine enforces the 
-- "Context." You cannot create a record unless BOTH IDs match a valid 
-- pair in the parent table. The atoms cannot be split.

-- =========================================================================
-- 💡 PORTFOLIO "MOFO" TIP:
-- =========================================================================
-- "I implemented Composite Foreign Keys to maintain strict relational 
-- integrity across my multi-tenant schema. By tethering child records to 
-- the parent's Composite Primary Key, I ensure that relationships are 
-- scoped correctly at the database level, preventing 'Cross-Tenant Glitches' 
-- where a child record could accidentally reference an ID belonging to a 
-- different parent context."
-- ===============================