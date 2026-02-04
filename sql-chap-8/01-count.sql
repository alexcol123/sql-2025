/* 
 📚 STAGE 34: THE COUNT COMMANDS
 =========================================================================
 Concept         Definition           The "Red Pill" Reality
 ----------      -------              ---------------------
 COUNT(*)        Total Rows           Counts every row, even if every 
                                      column is NULL. The "Global Census."

 COUNT(col)      Non-NULL Count       Only counts rows where that specific 
                                      column has data. Ignores the "Empty."

 COUNT(DISTINCT) Unique Count         Filters out duplicates. Answers: 
                                      "How many DIFFERENT days had bookings?"
 =========================================================================
*/

-- =========================================================================
-- 1. THE SAMPLE MANIFESTATION (Seeding for Practice)
-- =========================================================================
-- We create the data so we can test the math.
INSERT INTO bookings (booking_date, num_guests, amount_billed, amount_tipped, payment_id, table_id)
VALUES 
  ('2024-01-10', 2, 45.50, 5.00, 1, 5),
  ('2024-01-10', 4, 120.00, 20.00, 2, 2),
  ('2024-01-11', 2, 50.00, NULL, 1, 3), -- 💊 NULL Tip (The Ghost)
  ('2024-01-12', 6, 200.00, 40.00, 3, 1);


-- =========================================================================
-- 2. THE ANALYTIC QUERIES (Compression)
-- =========================================================================

-- 🎯 THE GLOBAL CENSUS
-- Answers: "How many total bookings exist in history?"
SELECT COUNT(*) FROM bookings;


-- 🎯 THE PRESENCE CHECKER
-- Answers: "How many bookings actually left a tip?"
-- 💊 RED PILL: Since Row #3 has a NULL tip, this will return 3, while COUNT(*) returns 4.
SELECT COUNT(amount_tipped) FROM bookings;


-- 🎯 THE UNIQUENESS FILTER
-- Answers: "On how many unique days did we actually have customers?"
-- 💊 RED PILL: Even if we had 100 bookings on Jan 10th, DISTINCT only counts it ONCE.
SELECT COUNT(DISTINCT booking_date) FROM bookings;