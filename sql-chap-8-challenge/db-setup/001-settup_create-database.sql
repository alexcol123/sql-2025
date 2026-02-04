-- CREATE DATABASE dojo;

-- crete tables 

-- CREATE TABLE operators (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(100)
-- );

-- CREATE TABLE programs (
--     id SERIAL PRIMARY KEY,
--     title VARCHAR(100),
--     difficulty INT -- 1 to 10
-- );

-- CREATE TABLE training_logs (
--     id SERIAL PRIMARY KEY,
--     operator_id INT REFERENCES operators(id),
--     program_id INT REFERENCES programs(id),
--     score INT, -- 0 to 100
--     training_date DATE
-- );

-- SEED DATA
-- INSERT INTO operators (name) VALUES ('Neo'), ('Trinity'), ('Morpheus'), ('Cypher');
-- INSERT INTO programs (title, difficulty) VALUES ('Kung Fu', 8), ('Evasive Maneuvers', 7), ('Swordplay', 9), ('Agent Detection', 10);

-- INSERT INTO training_logs (operator_id, program_id, score, training_date) VALUES
-- (1, 1, 99, '2024-01-01'), (1, 2, 95, '2024-01-02'), (1, 1, 100, '2024-01-03'),
-- (2, 1, 88, '2024-01-01'), (2, 3, 92, '2024-01-02'), (2, 2, 85, '2024-01-03'),
-- (3, 4, 80, '2024-01-01'), (3, 1, 85, '2024-01-05'),
-- (4, 1, 40, '2024-01-01'), (4, 2, 30, '2024-01-02');