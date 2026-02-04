ALTER TABLE users
ADD CONSTRAINT yearly_salary_positive CHECK (salary > 0);

-- this command  on top wont work if there are salaries  equal to zero on our db 
-- so you would need to update them firs 

-- 1 with 
-- UPDATE users SET salary = NULL WHERE salary <= 0;

--2 run 
-- ALTER TABLE users
-- ADD CONSTRAINT yearly_salary_positive CHECK (salary > 0);

--3 check 
-- SELECT * FROM users