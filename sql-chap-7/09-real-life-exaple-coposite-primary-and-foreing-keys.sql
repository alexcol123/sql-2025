CREATE TABLE orders (
  shop_id INT,
  -- Column A
  order_number INT,
  -- Column B
  total_price NUMERIC,
  PRIMARY KEY (shop_id, order_number) -- Identity is (A + B)
);
CREATE TABLE order_items (
  id SERIAL PRIMARY KEY,
  product_name VARCHAR(255),
  -- 🖐️ WHERE DO THESE COME FROM? 
  -- YOU create them right here, just like any other column!
  -- You name them 'item_shop_id' and 'item_order_number' 
  -- so you know they are links.
  item_shop_id INT,
  item_order_number INT,
  -- 💊 THE TETHER:
  -- "Hey Postgres, take MY columns (item_shop_id, item_order_number)..."
  FOREIGN KEY (item_shop_id, item_order_number) -- "...and make sure they match the PARENT columns (shop_id, order_number)"
  REFERENCES orders (shop_id, order_number) ON DELETE CASCADE
);


-- DROP TABLE order_items, orders  CASCADE
-- INSERT INTO orders (shop_id, order_number, total_price)
-- VALUES (1, 500, 150.00);

-- INSERT INTO order_items (product_name, item_shop_id, item_order_number)
-- VALUES ('Keyboard', 1, 500);

-- SELECT * FROM  orders
SELECT * FROM  order_items