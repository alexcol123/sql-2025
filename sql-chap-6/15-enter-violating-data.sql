-- =========================================================================
-- STAGE 12: The Foreign Key Violation (Referential Integrity)
-- =========================================================================

-- ❌ THE GLITCH:
-- You are trying to link Max to Address ID 200.
-- But Address 200 does not exist in the 'addresses' table.
INSERT INTO users (first_name, last_name, email, address_id)
VALUES ('Max', 'Schwarz', 'max@test.com', 200);

-- 🤖 THE RESPONSE FROM THE ARCHITECT (The Error):
-- "insert or update on table 'users' violates foreign key constraint 'users_address_id_fkey'"
-- "DETAIL: Key (address_id)=(200) is not present in table 'addresses'."

-- 💊 THE REALIZATION: 
-- This error is your FRIEND. It ensures that your "Double Joins" 
-- will always work because the database guarantees that every 
-- 'address_id' actually leads somewhere.