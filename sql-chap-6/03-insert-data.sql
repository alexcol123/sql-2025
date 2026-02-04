-- =========================================================================
-- TASK 1: Bulk Insertion with instant ID feedback
-- =========================================================================
INSERT INTO cities (name)
VALUES ('Paris'),
  ('Tokyo'),
  ('Madrid'),
  ('Rome'),
  ('Sydney'),
  ('Dubai'),
  ('Toronto'),
  ('Cairo'),
  ('Seoul'),
  ('Mexico City')
RETURNING *;
-- Shows you the new IDs for the cities immediately.
-- =========================================================================
-- TASK 2: The "Safety" Delete
-- =========================================================================
-- PRO TIP: Using RETURNING on a DELETE lets you see exactly what was 
-- destroyed before it's gone forever. It’s like a final confirmation.
DELETE FROM cities
WHERE id BETWEEN 5 AND 10
RETURNING *;
-- =========================================================================
-- TASK 3: Verifying the Source of Truth
-- =========================================================================
SELECT *
FROM cities
ORDER BY name ASC;
-- =========================================================================
-- TASK 4: Inserting Addresses (The ID Trail)
-- =========================================================================
-- We use RETURNING here so we know exactly which Address IDs to give the Users.
INSERT INTO addresses (street, house_number, city_id)
VALUES ('Teststreet', '8A', 3),
  ('Some street', '10', 1),
  ('Teststreet', '1', 3),
  ('My street', '101', 2)
RETURNING id,
  street;
-- You can return just specific columns too!
-- =========================================================================
-- TASK 5: Inserting Users (The Final Link)
-- =========================================================================
INSERT INTO users (first_name, last_name, email, address_id)
VALUES ('Max', 'Schwarz', 'max@test.com', 2),
  ('Manuel', 'Lorenz', 'manu@test.com', 2),
  ('Julie', 'Barnes', 'julie@barns.com', 2)
RETURNING *;
-- Confirms the users are created and shows their new IDs.
-- FINAL VIEW
SELECT *
FROM users;