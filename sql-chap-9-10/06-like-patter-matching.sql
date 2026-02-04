/* 
 📚 STAGE 51: THE PATTERN SCANNERS
 =========================================================================
 Keyword         Role                 The "Red Pill" Reality
 ----------      -------              ---------------------
 LIKE            Strict Scanner       Case-sensitive matching. 'Max' is NOT 'max'.
 
 ILIKE           Insensitive Scanner  Postgres-specific. Ignores casing. 
                                      'Max' matches 'max'.

 % (Wildcard)    Multi-Atom           Matches ZERO or more characters. 
                                      'Ma%' matches 'Max', 'Manuel', 'Matrix'.

 _ (Placeholder) Single-Atom          Matches exactly ONE character. 
                                      'M_x' matches 'Max', 'Mix'.
 =========================================================================
*/

-- =========================================================================
-- 1. THE % WILDCARD (The Genetic Search)
-- =========================================================================

-- 🎯 STARTS WITH: Matches any name beginning with 'Ma'
SELECT first_name FROM memberships WHERE first_name LIKE 'Ma%';

-- 🎯 CONTAINS: Matches any name with an 'h' anywhere in it
SELECT first_name FROM memberships WHERE first_name LIKE '%h%';

-- 🎯 ENDS WITH: Matches any name ending with 's'
SELECT first_name FROM memberships WHERE first_name ILIKE '%s';


-- =========================================================================
-- 2. THE _ UNDERSCORE (The Fixed-Length Search)
-- =========================================================================
-- 💊 RED PILL: The underscore is a placeholder for exactly ONE character.
-- It's not just for spaces; it's a "Wildcard for one slot."

-- 🎯 EXACT LENGTH: Finds names starting with 'J' that are exactly 5 letters long.
-- Result: 'James', 'Julie'
SELECT first_name FROM memberships WHERE first_name LIKE 'J____';

-- 🎯 OFFSET SEARCH: Finds names where 'n' is the 3rd letter.
-- Result: 'Anna', 'Chris'
SELECT first_name FROM memberships WHERE first_name LIKE '__n%';


-- =========================================================================
-- 3. THE MASTER SCAN (Combining Logic)
-- =========================================================================
-- 🎯 THE DUAL FILTRATION: 
-- Find users whose first name starts with 'J' AND last name ends with 's'.
-- 💊 MOFO MOVE: We use ILIKE to ignore whatever casing Agent Smith used.

SELECT * FROM memberships 
WHERE first_name ILIKE 'j%' 
  AND last_name ILIKE '%s';