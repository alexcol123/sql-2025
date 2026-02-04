/* 
 📚 STAGE 45: NUMERIC MANIPULATION & PRECISION
 =========================================================================
 Function        Role                 The "Red Pill" Reality
 ----------      -------              ---------------------
 CEIL(n)         The Ceiling          Always rounds UP to the next integer. 
                                      Even 1.1 becomes 2.

 FLOOR(n)        The Ground           Always rounds DOWN to the next integer. 
                                      Even 1.9 becomes 1.

 ROUND(n, p)     The Negotiator       Rounds to the nearest value based on 
                                      precision (p). 0.5 rounds up.

 TRUNC(n, p)     The Blade            Cuts off decimals at precision (p) 
                                      without rounding.

 💡 PORTFOLIO "MOFO" TIP:
 "I implement Precision-Aware Arithmetic at the database layer. By 
 utilizing functions like TRUNC and NUMERIC data types, I eliminate 
 'Floating Point Drift' and ensure that rounding logic is centralized 
 in the Source of Truth. This prevents discrepancies between the 
 Next.js backend and the React UI, ensuring that the simulation's 
 ledger is mathematically absolute."
 =========================================================================
*/

-- =========================================================================
-- 1. REVENUE CALCULATIONS (Scalar vs. Aggregate Math)
-- =========================================================================

-- 🎯 THE INDIVIDUAL TRACE: Per-row calculation
-- Answers: "How much does each specific member pay per year?"
SELECT (price * billing_frequency) AS annual_revenue
FROM memberships;

-- 🎯 THE TOTAL MASS: Aggregating the math
-- Answers: "What is the total annual revenue of the entire simulation?"
SELECT SUM(price * billing_frequency) AS total_annual_revenue
FROM memberships;


-- =========================================================================
-- 2. THE ROUNDING BOUNCERS (Controlling Consumption)
-- =========================================================================

-- 🎯 CEIL: Force Round Up
-- Use case: Charging for "started" hours or units.
SELECT CEIL(consumption) FROM memberships;

-- 🎯 FLOOR: Force Round Down
-- Use case: Calculating full years or completed cycles.
SELECT FLOOR(consumption) FROM memberships;


-- =========================================================================
-- 3. PRECISION CONTROL (The Handshake)
-- =========================================================================

-- 🎯 ROUND: Standard Precision
-- Rounds to 1 decimal place. (e.g., 10.55 becomes 10.6)
SELECT ROUND(consumption, 1) FROM memberships;

-- 🎯 TRUNC: Surgical Removal
-- 💊 THE RED PILL: TRUNC doesn't care about the next digit. 
-- 10.59 TRUNCated to 1 decimal becomes 10.5. (It just deletes the 9).
SELECT TRUNC(consumption, 1) FROM memberships;