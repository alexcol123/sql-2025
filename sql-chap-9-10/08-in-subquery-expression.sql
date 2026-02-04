/* 
 📚 STAGE 53: THE MEMBERSHIP BOUNCER (IN)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 IN (list)       The Guest List       Checks if a value exists within a 
                                      pre-defined, static set of options.
 
 IN (subquery)   The Dynamic List     Checks if a value exists within a 
                                      list generated on the fly.

 NOT IN          The Exclusion        Manifests only the entities that are 
                                      NOT on the guest list.

 💡 PORTFOLIO "MOFO" TIP (ARCHITECT'S LAW):
 "I utilize Set-based Filtering with IN Subqueries to enforce relational 
 constraints on my data. Unlike a JOIN, which can cause result-set 
 inflation, IN provides a clean, performant predicate for checking 
 membership in a dynamic set. This allows me to create 'Existence-based' 
 reports—like identifying all users with active bookings—without the 
 overhead of a full relational trace."
 =========================================================================
*/

-- =========================================================================
-- 1. THE STATIC GUEST LIST (The Clean Filter)
-- =========================================================================
-- 🎯 THE GOAL: Find specific users by name.
-- 💊 RED PILL: Cleaner and more performant than multiple 'OR' statements.

SELECT id 
FROM customers 
WHERE first_name IN ('Max', 'Manu');


-- =========================================================================
-- 2. THE EXCLUSION PROTOCOL
-- =========================================================================
-- 🎯 THE GOAL: Find everyone who is NOT part of the 'Admin' names.
SELECT id 
FROM customers 
WHERE first_name NOT IN ('Max', 'Manu');


-- =========================================================================
-- 3. THE DYNAMIC GUEST LIST (Nested Logic)
-- =========================================================================
-- 🎯 THE GOAL: Find emails of customers who have at least one order.
-- 💊 THE REALIZATION: The subquery manifests a list of IDs from the 
-- orders table, and the outer query filters the customers based on that list.

SELECT email
FROM customers
WHERE id IN (
    SELECT customer_id 
    FROM orders
);

/*
 ⚠️ ARCHITECT'S WARNING: THE NULL GLITCH
 If the subquery in a 'NOT IN' clause returns even one NULL value, 
 the entire query will return 0 rows. 
 For safety in large simulations, always consider 'NOT EXISTS'.
*/