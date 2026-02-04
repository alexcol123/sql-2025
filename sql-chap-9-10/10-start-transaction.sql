-- BEGIN  ;

-- INSERT INTO customers(
--     first_name,
--     last_name,
--     email
-- )
-- VALUES(
--     'Marry',
--     'White',
--     'white@test.com'
-- );

--SAVEPOINT save_1;

-- INSERT INTO orders(
--    amount_billed,
--    customer_id 
-- )
-- VALUES(
    
--     10
-- );

--  ROLLBACK TO save_1;


 COMMIT;