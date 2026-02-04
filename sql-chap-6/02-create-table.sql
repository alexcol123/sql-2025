-- /* 
-- 📚 QUICK REFERENCE: POSTGRESQL MAIN DATA TYPES
-- =========================================================================
-- TEXT TYPES
-- Type            Description                  When to use
-- ----------      -----------                  -----------
-- VARCHAR(n)      Variable length (limit n)    Names, titles, emails (e.g., VARCHAR(255))
-- TEXT            Unlimited length             Descriptions, blog posts, comments
-- CHAR(n)         Fixed length                 State codes (e.g., CHAR(2) for "NY", "CA")

-- NUMERIC TYPES
-- Type            Description                  When to use
-- ----------      -----------                  -----------
-- INT             Standard whole number        Counts, small IDs
-- BIGINT          Huge whole number            Recommended for IDs in large apps
-- NUMERIC(p,s)    Exact decimal                Money/Prices (e.g., NUMERIC(10,2))
-- SERIAL          Auto-incrementing INT        Standard Primary Keys

-- LOGICAL & SPECIAL TYPES
-- Type            Description                  When to use
-- ----------      -----------                  -----------
-- BOOLEAN         True/False                   Status flags (e.g., is_active)
-- DATE            Date only                    Birthdays, fulfillment dates
-- TIMESTAMP       Date + Time                  created_at or updated_at tracking
-- JSONB           Binary JSON                  Flexible metadata or unstructured data
-- UUID            Universally Unique ID        More secure than SERIAL for public URLs

-- 🛠 THE "MAIN OPTIONS" (CONSTRAINTS & FLAGS)
-- -------------------------------------------
-- PRIMARY KEY:       The unique fingerprint for the row.
-- NOT NULL:          Prevents the column from being empty.
-- UNIQUE:            Prevents the same value twice (Crucial for emails/usernames).
-- DEFAULT:           Sets a value automatically (e.g., DEFAULT CURRENT_TIMESTAMP).
-- CHECK (condition): Logical rules (e.g., CHECK (price > 0)).
-- REFERENCES:        Creates a Foreign Key link to another table.
-- ON DELETE CASCADE: Automatically deletes child rows if the parent is deleted.
-- =========================================================================
-- */

-- -- ==========================================
-- -- 1. USERS TABLE
-- -- ==========================================
-- CREATE TABLE users (
--   id SERIAL PRIMARY KEY,
--   first_name VARCHAR(300) NOT NULL,
--   last_name VARCHAR(300) NOT NULL,
--   email VARCHAR(300) NOT NULL,
--   address_id INT NOT NULL
-- );

-- -- ==========================================
-- -- 2. ADDRESSES TABLE
-- -- ==========================================
-- CREATE TABLE addresses (
--   id SERIAL PRIMARY KEY,
--   street VARCHAR(300) NOT NULL,
--   house_number VARCHAR(500) NOT NULL,
--   city_id INT NOT NULL
-- );

-- -- ==========================================
-- -- 3. CITIES TABLE
-- -- ==========================================
-- CREATE TABLE cities (
--   id SERIAL PRIMARY KEY,
--   name VARCHAR(300) NOT NULL
-- );

-- -- =========================================================================
-- -- 💡 PRO-TIP FOR YOUR PORTFOLIO:
-- -- ===================


ALTER TABLE cities
ADD CONSTRAINT unique_city_name UNIQUE (name);