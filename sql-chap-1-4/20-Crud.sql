-- -- ==========================================
-- -- 1.Create Db  Sales
-- -- ==========================================
--  CREATE  DATABASE sales_example
-- CREATE TABLE IF NOT EXISTS sales (
--   id SERIAL PRIMARY KEY,
--   date_created DATE DEFAULT CURRENT_DATE, -- Changed 'DATA' to 'DATE'
--   date_fulfilled DATE,
--   customer_name VARCHAR(300) NOT NULL,
--   product_name VARCHAR(300) NOT NULL,
--   volume NUMERIC(10, 3) NOT NULL CHECK(volume > 0), 
--   is_recurring BOOLEAN DEFAULT FALSE,
--   is_disputed BOOLEAN DEFAULT FALSE 
-- );

SELECT * FROM sales