-- INSERT INTO employees (first_name, last_name, birthdate, email)
-- VALUES (
--     'Max',
--     'Schartz',
--     '1989-06-10',
--     'max@gmail.com'
--   );
-- INSERT INTO intranet_accounts (email, password)
-- VALUES (
--     'email:character varying',
--     'password:character varying'
--   );
-- INSERT INTO intranet_accounts (employee_id, password)
-- VALUES (1, 'abc_password_123');


WITH new_employee AS (
  INSERT INTO employees (first_name, last_name, birthdate, email)
  VALUES ('Julie', 'Barnes', '1992-12-15', 'julie@gmail.com')
  RETURNING id -- 💊 Capture the generated soul of the record
)
INSERT INTO intranet_accounts (employee_id, password)
SELECT id, 'julie_secure_99' FROM new_employee;