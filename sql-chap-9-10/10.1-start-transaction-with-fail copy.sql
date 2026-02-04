/* 
 📚 STAGE 55.2: THE SAVEPOINT LABORATORY
 =========================================================================
 Mission: Create a human, then attempt a 'Glitched' order. 
 Use the Savepoint to erase the glitch without losing the human.
 =========================================================================
*/

-- 1. OPEN THE PORTAL
BEGIN; 

-- 2. STAGE 1: SUCCESSFUL MANIFESTATION
-- Marry enters the simulation DNA.
INSERT INTO customers(first_name, last_name, email)
VALUES('Marry', 'White', 'white@test.com');

-- 3. THE CHECKPOINT (Savepoint)
-- 💊 THE RED PILL: We are "Saving our Progress" right here.
SAVEPOINT save_1;

-- 4. STAGE 2: THE GLITCH (The Illegal Maneuver)
-- 🎯 THE TEST: We try to link an order to customer ID 9999 (Which does NOT exist).
-- This will trigger a Foreign Key violation.
INSERT INTO orders(amount_billed, customer_id)
VALUES(10, 9999); 

-- 🤖 THE MATRIX RESPONSE:
-- At this point, Postgres will scream: "ERROR: insert or update on table 'orders' 
-- violates foreign key constraint." 

-- 5. THE SURGICAL UNDO
-- 💊 THE RED PILL: We don't want to lose Marry! 
-- We only want to undo the broken order.
ROLLBACK TO save_1;

-- 6. THE RECOVERY
-- Now that the glitch is erased, we can add a VALID order for Marry.
-- (Assuming Marry's actual ID is 1).
INSERT INTO orders(amount_billed, customer_id)
VALUES(10, 1); 

-- 7. FINALIZE REALITY
COMMIT;

-- =========================================================================
-- 🔍 VERIFICATION: WHAT IS REAL?
-- =========================================================================
-- Check if Marry survived:
SELECT * FROM customers WHERE email = 'white@test.com'; 

-- Check if the valid order survived:
SELECT * FROM orders WHERE amount_billed = 10;