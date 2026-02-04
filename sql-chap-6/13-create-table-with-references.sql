-- =========================================================================
-- THE RULES OF DESTRUCTION (COMPLETE ARSENAL)
-- =========================================================================

CREATE TABLE cities (
  id SERIAL PRIMARY KEY,
  name VARCHAR(300) NOT NULL
);

CREATE TABLE addresses (
  id SERIAL PRIMARY KEY,
  street VARCHAR(300) NOT NULL,
  house_number VARCHAR(50) NOT NULL,
  city_id INT NOT NULL
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(300) NOT NULL,
  last_name VARCHAR(300) NOT NULL,
  email VARCHAR(300) NOT NULL,

  -- 💊 OPTION A: ON DELETE RESTRICT (The Bouncer)
  -- address_id INT REFERENCES addresses(id) ON DELETE RESTRICT
  -- Logic: Blocks the delete. "You can't delete the house while people live there."

  -- 💊 OPTION B: ON DELETE CASCADE (The Domino)
  -- address_id INT REFERENCES addresses(id) ON DELETE CASCADE
  -- Logic: If the house is deleted, the user is deleted too. (The Nuclear Option).

  -- 💊 OPTION C: ON DELETE SET NULL (The Orphanage)
  -- address_id INT REFERENCES addresses(id) ON DELETE SET NULL
  -- Logic: If the house is deleted, the user survives but their address becomes NULL.
  -- ⚠️ REQUIREMENT: The address_id column must NOT have a 'NOT NULL' constraint.

  -- 💊 OPTION D: ON DELETE SET DEFAULT (The Re-routing)
  -- address_id INT DEFAULT 1 REFERENCES addresses(id) ON DELETE SET DEFAULT
  -- Logic: If the house is deleted, the user is moved to a "Default" ID (e.g., ID 1).
  -- ⚠️ REQUIREMENT: You must define a 'DEFAULT' value on the column.

  address_id INT REFERENCES addresses(id) ON DELETE CASCADE
);