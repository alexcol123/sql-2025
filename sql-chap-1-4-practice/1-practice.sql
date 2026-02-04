-- -- ==========================================
-- -- 1. DATABASE & TABLE SETUP
-- -- ==========================================
-- -- CREATE DATABASE shop1;

-- CREATE TABLE IF NOT EXISTS products (
--   product_name VARCHAR(200),
--   price NUMERIC(6, 2), 
--   description VARCHAR(500),
--   amount_in_stock INT,
--   image VARCHAR(500)
-- );

-- -- ==========================================
-- -- 2. INITIAL DATA INSERTION
-- -- ==========================================
-- INSERT INTO products (product_name, price, description, amount_in_stock)
-- VALUES ('hot dog', 20.00, 'single hotdog', 10);

-- -- ==========================================
-- -- 3. SCHEMA REFINEMENT (Rules & Defaults)
-- -- ==========================================

-- -- A. Set Defaults and Types
-- ALTER TABLE products 
--   ALTER COLUMN image TYPE VARCHAR(500),
--   ALTER COLUMN image SET DEFAULT 'default.jpg';

-- -- B. Set Mandatory Fields (NOT NULL)
-- ALTER TABLE products
--   ALTER COLUMN price SET NOT NULL,
--   ALTER COLUMN description SET NOT NULL,
--   ALTER COLUMN product_name SET NOT NULL;

-- -- C. Add Primary Key (Auto-incrementing ID)
-- ALTER TABLE products ADD COLUMN id SERIAL PRIMARY KEY;

-- -- ==========================================
-- -- 4. DATA CLEANUP (Required for Constraints)
-- -- ==========================================
-- -- If any stock is 0 or less, we must fix it before adding the CHECK constraint
-- UPDATE products SET amount_in_stock = 1 WHERE amount_in_stock <= 0;

-- -- ==========================================
-- -- 5. APPLY SECURITY CONSTRAINTS (Logic Rules)
-- -- ==========================================
-- ALTER TABLE products 
--   ADD CONSTRAINT price_positive CHECK (price > 0),
--   ADD CONSTRAINT amount_in_stock CHECK (amount_in_stock > 0);

-- -- ==========================================
-- -- 6. BULK DATA INSERTION
-- -- ==========================================
-- INSERT INTO products (product_name, price, description, amount_in_stock) 
-- VALUES
--   ('apple pie', 6.00, 'single pie', 10),
--   ('Chocolate Fudge Brownie', 4.50, 'Rich and chewy chocolate brownie', 25),
--   ('Blueberry Muffin', 3.25, 'Freshly baked muffin with real blueberries', 15),
--   ('Strawberry Cheesecake', 12.00, 'Creamy New York style cheesecake', 8),
--   ('Butter Croissant', 2.75, 'Buttery and flaky classic French pastry', 20),
--   ('Red Velvet Cupcake', 3.50, 'Soft red velvet cake with cream cheese frosting', 12);

-- -- ==========================================
-- -- 7. VERIFICATION & AUDIT
-- -- ==========================================

-- -- View all products
-- SELECT * FROM products;

-- -- View all constraints to ensure "amount_in_stock" is checking the correct column
-- SELECT 
--     tc.constraint_name, 
--     cc.check_clause
-- FROM 
--     information_schema.table_constraints AS tc 
-- JOIN 
--     information_schema.check_constraints AS cc 
--     ON tc.constraint_name = cc.constraint_name
-- WHERE 
--     tc.table_name = 'products';