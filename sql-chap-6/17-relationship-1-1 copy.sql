-- =========================================================================
-- 1. THE PARENT: EMPLOYEES (The Immutable Identity)
-- =========================================================================
CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(300) NOT NULL,
  last_name VARCHAR(300) NOT NULL,
  birthdate DATE NOT NULL,
  email VARCHAR(200) UNIQUE NOT NULL
);
-- =========================================================================
-- 2. THE CHILD: INTRANET_ACCOUNTS (The Security Access)
-- =========================================================================
CREATE TABLE intranet_accounts (
  id SERIAL PRIMARY KEY,
  -- 💊 FIX 1: Added 'UNIQUE' to ensure 1:1 relationship.
  -- 💊 FIX 2: Corrected 'employees' table name reference.
  employee_id INT UNIQUE NOT NULL REFERENCES employees (id) ON DELETE CASCADE,
  password VARCHAR(200) NOT NULL
);