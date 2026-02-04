-- -- =========================================================================
-- -- TASK 1: How do you get a unique list sorted A-Z?
-- -- =========================================================================
-- -- This gives you one of every customer name, sorted alphabetically.
-- SELECT DISTINCT customer_name 
-- FROM sales
-- ORDER BY customer_name ASC; -- 'ASC' is optional as it's the default

-- -- =========================================================================
-- -- TASK 2: How do you sort in reverse (Z-A)?
-- -- =========================================================================
-- SELECT DISTINCT customer_name
-- FROM sales
-- ORDER BY customer_name DESC;

-- -- =========================================================================
-- -- TASK 3: How does DISTINCT work with multiple columns?
-- -- =========================================================================
-- -- IMPORTANT: This doesn't just find unique names. It finds unique 
-- -- COMBINATIONS of name + product + volume.
-- -- If 'John' bought 'Apple' twice at volume 10, it shows once.
-- -- If 'John' bought 'Apple' once at volume 10 and once at volume 5, both show!
-- SELECT DISTINCT customer_name, product_name, volume
-- FROM sales
-- ORDER BY customer_name DESC;

-- -- =========================================================================
-- -- TASK 4: [NEW EXAMPLE] Sorting by multiple columns
-- -- =========================================================================
-- -- You can sort by name A-Z, and THEN sort their specific orders by volume.
-- SELECT customer_name, product_name, volume
-- FROM sales
-- ORDER BY customer_name ASC, volume DESC;

-- =========================================================================
-- TASK 5: [NEW EXAMPLE] Using DISTINCT to find "What products do we sell?"
-- =========================================================================
SELECT DISTINCT product_name
FROM sales
ORDER BY product_name;