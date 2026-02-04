/* 
 📚 STAGE 41: DYNAMIC FILTERING (The Nested Subquery)
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 Derived Table   Subquery in FROM     A "virtual table" created on the fly 
 just for the duration of the query.
 
 Scalar Subquery Single Value         A query that returns exactly one 
 number, used as a filter target.
 
 Dynamic Predicate HAVING = (...)     Filtering a group by a value that the 
 database calculates itself.
 =========================================================================
 */
-- 1. Create the base reality: Group by date and SUM the bills.
SELECT booking_date,
  SUM(amount_billed) AS daily_sum
FROM bookings
GROUP BY booking_date;
-- 2. Wrap Step 1 in parentheses to create a "Derived Table".
-- We then use MIN() to find the lowest total in history.
SELECT MIN(daily_sum)
FROM (
    SELECT booking_date,
      SUM(amount_billed) AS daily_sum
    FROM bookings
    GROUP BY booking_date
  ) AS daily_totals;
-- 💊 THE BOUNCER: Subqueries in FROM must have an Alias!
-- 3. We group the real bookings again and use HAVING to filter.
-- The database will compare EVERY day's total to the number found in Step 2.
SELECT booking_date
FROM bookings
GROUP BY booking_date
HAVING SUM(amount_billed) = (
    -- 🧠 LEVEL 2: The Floor Finder from Step 2
    SELECT MIN(daily_sum)
    FROM (
        -- 🧠 LEVEL 1: The Base Summary from Step 1
        SELECT booking_date,
          SUM(amount_billed) AS daily_sum
        FROM bookings
        GROUP BY booking_date
      ) AS daily_totals
  );