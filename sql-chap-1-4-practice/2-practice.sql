-- -- =========================================================================
-- -- TASK 1: How do you create a basic table without any constraints?
-- -- =========================================================================
-- CREATE TABLE IF NOT EXISTS employees (
--   first_name VARCHAR(250),
--   last_name VARCHAR(250),
--   email TEXT,
--   salary NUMERIC(9, 2),
--   department TEXT
-- );

-- -- =========================================================================
-- -- TASK 2: How do you perform a standard INSERT to verify the table works?
-- -- =========================================================================
-- INSERT INTO employees (first_name, last_name, email, salary, department)
-- VALUES ('Martin', 'Rogers', 'mrog@gmail.com', 158251.25, 'marketing');

-- -- =========================================================================
-- -- TASK 3: How do you add NOT NULL rules and a DEFAULT value to existing columns?
-- -- =========================================================================
-- ALTER TABLE employees
--   ALTER COLUMN first_name SET NOT NULL,
--   ALTER COLUMN last_name SET NOT NULL,
--   ALTER COLUMN email SET NOT NULL,
--   ALTER COLUMN department SET DEFAULT 'Unassigned';

-- -- =========================================================================
-- -- TASK 4: How do you test if a DEFAULT value works by skipping a column?
-- -- =========================================================================
-- -- We omit 'department' here to see if 'Unassigned' is applied automatically.
-- INSERT INTO employees (first_name, last_name, email, salary)
-- VALUES ('Janet', 'Smith', 'jsmith@gmail.com', 18251.05);

-- -- =========================================================================
-- -- TASK 5: How do you add logical CHECK constraints to existing data?
-- -- =========================================================================
-- ALTER TABLE employees
--   ADD CONSTRAINT salary_min CHECK (salary > 500),
--   ADD CONSTRAINT email_check CHECK (email LIKE '%@%');

-- -- =========================================================================
-- -- TASK 6: How do you inspect the database to see all active CHECK constraints?
-- -- =========================================================================
-- SELECT 
--     tc.constraint_name, 
--     cc.check_clause
-- FROM 
--     information_schema.table_constraints AS tc 
-- JOIN 
--     information_schema.check_constraints AS cc 
--     ON tc.constraint_name = cc.constraint_name
-- WHERE 
--     tc.table_name = 'employees';

-- -- =========================================================================
-- -- TASK 7: How do you add an auto-incrementing Primary Key to an existing table?
-- -- =========================================================================
-- ALTER TABLE employees
--   ADD COLUMN id SERIAL PRIMARY KEY;

-- -- =========================================================================
-- -- TASK 8: How do you verify that your constraints are actually working?
-- -- =========================================================================
-- -- This SHOULD FAIL because the salary (100.05) is less than the salary_min (500).
-- INSERT INTO employees (first_name, last_name, email, salary)
-- VALUES ('Test', 'User', 'test@gmail.com', 100.05);

-- -- Final Check
-- SELECT * FROM employees;