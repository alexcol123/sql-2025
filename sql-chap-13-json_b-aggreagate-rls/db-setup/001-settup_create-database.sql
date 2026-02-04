-- ====================================
-- JSON_AGG TUTORIAL FOR BEGINNERS
-- ====================================

-- What is json_agg?
-- json_agg is a PostgreSQL function that aggregates rows into a JSON array.
-- Think of it as collecting multiple rows and packaging them into a single JSON array.

-- ====================================
-- SETUP: Create Sample Tables
-- ====================================

-- Let's create simple tables for a book store scenario


-- crete db 
--CREATE DATABASE bookstore

-- DROP TABLE IF EXISTS book_reviews;
-- DROP TABLE IF EXISTS books;
-- DROP TABLE IF EXISTS authors;


-- -- Authors table
-- CREATE TABLE authors (
--     author_id SERIAL PRIMARY KEY,
--     name VARCHAR(100),
--     country VARCHAR(50)
-- );

-- -- Books table
-- CREATE TABLE books (
--     book_id SERIAL PRIMARY KEY,
--     title VARCHAR(200),
--     author_id INTEGER REFERENCES authors(author_id),
--     price DECIMAL(10,2),
--     published_year INTEGER
-- );

-- -- Book Reviews table
-- CREATE TABLE book_reviews (
--     review_id SERIAL PRIMARY KEY,
--     book_id INTEGER REFERENCES books(book_id),
--     reviewer_name VARCHAR(100),
--     rating INTEGER,
--     comment TEXT
-- );


-- insert data 
-- CREATE TABLE authors (
--     author_id SERIAL PRIMARY KEY,
--     name VARCHAR(100),
--     country VARCHAR(50)
-- );
-- Insert authors
-- INSERT INTO authors (name, country) VALUES
-- ('J.K. Rowling', 'UK'),
-- ('George Orwell', 'UK'),
-- ('Gabriel Garcia Marquez', 'Colombia');

-- -- Insert books
-- INSERT INTO books (title, author_id, price, published_year) VALUES
-- ('Harry Potter', 1, 19.99, 1997),
-- ('1984', 2, 14.99, 1949),
-- ('Animal Farm', 2, 12.99, 1945),
-- ('One Hundred Years of Solitude', 3, 16.99, 1967);

-- -- Insert reviews
-- INSERT INTO book_reviews (book_id, reviewer_name, rating, comment) VALUES
-- (1, 'Alice', 5, 'Amazing book!'),
-- (1, 'Bob', 4, 'Really enjoyed it'),
-- (1, 'Charlie', 5, 'Best fantasy ever'),
-- (2, 'David', 5, 'Dystopian masterpiece'),
-- (2, 'Eve', 4, 'Thought-provoking'),
-- (3, 'Frank', 4, 'Classic satire'),
-- (4, 'Grace', 5, 'Magical realism at its best');


-- check there is data on tables
SELECT * from books
-- SELECT * from authors
-- SELECT * from book_reviews