-- =========================================================================
-- TASK 1: How do you find a specific row using its unique ID?
-- =========================================================================
-- The WHERE clause filters the results so you only see the data you want.
SELECT * FROM sales
WHERE id = 8;

-- =========================================================================
-- TASK 2: How do you select only specific columns instead of everything?
-- =========================================================================
-- Instead of using '*', listing columns is better for performance 
-- and makes the output easier to read.
SELECT date_created, customer_name, product_name, volume
FROM sales;

-- =========================================================================
-- TASK 3: How do you rename columns in the result (Aliasing)?
-- =========================================================================
-- The 'AS' keyword renames the column header in the output only. 
-- It does NOT change the actual table name.
SELECT 
    date_created AS created, 
    customer_name AS Name, 
    product_name, 
    volume
FROM sales;

-- =========================================================================
-- TASK 4: How do you add a "Static" or "Literal" column?
-- =========================================================================
-- By putting text in single quotes, you create a new column 
-- that says the same thing for every single row. 
-- This is useful for labeling your results or adding notes.
SELECT 
    'sample column' AS note, 
    date_created, 
    customer_name, 
    product_name, 
    volume
FROM sales;

-- =========================================================================
-- TASK 5: How do you perform Math/Calculations in a query?
-- =========================================================================
-- SQL can perform math (/, *, +, -) on numeric columns. 
-- The table's data stays the same; only the output is calculated.
-- Note: Always use an Alias (AS) for math columns so they have a name.
SELECT 
    'sample column' AS label, 
    date_created,
    customer_name, 
    product_name, 
    volume / 100 AS volume_div_100 
FROM sales;