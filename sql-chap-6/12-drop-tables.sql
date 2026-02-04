-- =========================================================================
-- THE RULE OF DESTRUCTION
-- =========================================================================
-- 💊 THE BRUTE FORCE (CASCADE):
-- Adding CASCADE bypasses the dependency glitch. It allows you to 
-- drop tables in ANY order because it forcibly removes the 
-- relationship links (Foreign Keys).

-- 💊 THE ARCHITECT'S WISDOM:
-- While CASCADE is easy, a "Mofo" dev knows the order because:
-- 1. CREATION still requires order (Parent must exist before Child).
-- 2. CASCADE can cause "Collateral Damage" by silently removing 
--    constraints you might have wanted to keep.

-- 💊 THE BULLETPROOF RESET:
-- DROP TABLE IF EXISTS users, addresses, cities CASCADE;
