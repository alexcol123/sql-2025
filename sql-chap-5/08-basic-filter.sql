/* 
📚 QUICK REFERENCE: SQL COMPARISON & LOGIC
==========================================
Operator      Meaning                      Example
----------    -------                      -------
=             Equal to                     WHERE volume = 100
!= or <>      Not equal to                 WHERE id != 10
>             Greater than                 WHERE volume > 100
<             Less than                    WHERE volume < 100
>=            Greater than or equal to     WHERE id >= 6
<=            Less than or equal to        WHERE id <= 6
IS TRUE       Check if Boolean is True     WHERE is_disputed IS TRUE
IS FALSE      Check if Boolean is False    WHERE is_recurring IS FALSE
AND           Both conditions must be true WHERE price > 10 AND volume > 5
OR            Either condition can be true WHERE volume > 1000 OR is_disputed IS TRUE
*/

-- =========================================================================
-- TASK 1: Find a specific row range (Greater than or equal to)
-- =========================================================================
SELECT * FROM sales
WHERE id >= 6;

-- =========================================================================
-- TASK 2: Filter by a numeric value
-- =========================================================================
SELECT * FROM sales
WHERE volume > 1000;

-- =========================================================================
-- TASK 3: Filter by a Boolean (False)
-- =========================================================================
SELECT * FROM sales
WHERE is_recurring IS FALSE;

-- =========================================================================
-- TASK 4: Combining conditions with AND (Restrictive)
-- Both rules must be met for a row to appear.
-- =========================================================================
SELECT * FROM sales
WHERE (is_disputed IS TRUE)
AND (volume > 1500);

-- =========================================================================
-- TASK 5: Combining conditions with OR (Inclusive)
-- If either rule is met, the row appears.
-- =========================================================================
SELECT * FROM sales
WHERE (is_disputed IS TRUE)
OR (volume > 1500);