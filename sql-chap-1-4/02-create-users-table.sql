
CREATE TYPE employment_status AS ENUM('employed', 'self_employed', 'unemployed');


CREATE TABLE users (
    full_name VARCHAR(200),
    salary INT,
    current_status employment_status -- Using the custom ENUM type
);