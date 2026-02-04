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
DROP TABLE IF EXISTS book_reviews;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
-- Authors table
CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(50)
);
-- Books table
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    author_id INTEGER REFERENCES authors(author_id),
    price DECIMAL(10, 2),
    published_year INTEGER
);
-- Book Reviews table
CREATE TABLE book_reviews (
    review_id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES books(book_id),
    reviewer_name VARCHAR(100),
    rating INTEGER,
    comment TEXT
);
-- ====================================
-- INSERT SAMPLE DATA
-- ====================================
-- Insert authors
INSERT INTO authors (name, country)
VALUES ('J.K. Rowling', 'UK'),
    ('George Orwell', 'UK'),
    ('Gabriel Garcia Marquez', 'Colombia');
-- Insert books
INSERT INTO books (title, author_id, price, published_year)
VALUES ('Harry Potter', 1, 19.99, 1997),
    ('1984', 2, 14.99, 1949),
    ('Animal Farm', 2, 12.99, 1945),
    ('One Hundred Years of Solitude', 3, 16.99, 1967);
-- Insert reviews
INSERT INTO book_reviews (book_id, reviewer_name, rating, comment)
VALUES (1, 'Alice', 5, 'Amazing book!'),
    (1, 'Bob', 4, 'Really enjoyed it'),
    (1, 'Charlie', 5, 'Best fantasy ever'),
    (2, 'David', 5, 'Dystopian masterpiece'),
    (2, 'Eve', 4, 'Thought-provoking'),
    (3, 'Frank', 4, 'Classic satire'),
    (4, 'Grace', 5, 'Magical realism at its best');
-- ====================================
-- EXAMPLE 1: Basic json_agg
-- ====================================
-- Get all book titles as a JSON array
SELECT json_agg(title) AS all_books
FROM books;
-- Result: ["Harry Potter", "1984", "Animal Farm", "One Hundred Years of Solitude"]
-- ====================================
-- EXAMPLE 2: json_agg with Multiple Columns
-- ====================================
-- Get books with title and price as JSON objects in an array
SELECT json_agg(
        json_build_object(
            'title',
            title,
            'price',
            price
        )
    ) AS books_with_prices
FROM books;
-- Result: [{"title":"Harry Potter","price":19.99}, {"title":"1984","price":14.99}, ...]
-- ====================================
-- EXAMPLE 3: json_agg with GROUP BY
-- ====================================
-- Get all books grouped by author
-- This is where json_agg really shines!
SELECT a.name AS author_name,
    json_agg(b.title) AS books
FROM authors a
    LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id,
    a.name;
-- Result:
-- J.K. Rowling | ["Harry Potter"]
-- George Orwell | ["1984", "Animal Farm"]
-- Gabriel Garcia Marquez | ["One Hundred Years of Solitude"]
-- ====================================
-- EXAMPLE 4: json_agg with Complete Book Info
-- ====================================
-- Get authors with detailed book information
SELECT a.name AS author_name,
    a.country,
    json_agg(
        json_build_object(
            'title',
            b.title,
            'price',
            b.price,
            'year',
            b.published_year
        )
    ) AS books
FROM authors a
    LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id,
    a.name,
    a.country;
-- ====================================
-- EXAMPLE 5: Nested json_agg
-- ====================================
-- Get books with their reviews aggregated
SELECT b.title,
    b.price,
    json_agg(
        json_build_object(
            'reviewer',
            r.reviewer_name,
            'rating',
            r.rating,
            'comment',
            r.comment
        )
    ) AS reviews
FROM books b
    LEFT JOIN book_reviews r ON b.book_id = r.book_id
GROUP BY b.book_id,
    b.title,
    b.price;
-- ====================================
-- EXAMPLE 6: Complete Nested Structure
-- ====================================
-- Get authors with books and reviews all in one query
SELECT a.name AS author_name,
    json_agg(
        json_build_object(
            'book_title',
            b.title,
            'price',
            b.price,
            'reviews',
            (
                SELECT json_agg(
                        json_build_object(
                            'reviewer',
                            br.reviewer_name,
                            'rating',
                            br.rating
                        )
                    )
                FROM book_reviews br
                WHERE br.book_id = b.book_id
            )
        )
    ) AS books_with_reviews
FROM authors a
    LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id,
    a.name;
-- ====================================
-- EXAMPLE 7: Filtering with json_agg
-- ====================================
-- Get only highly rated books (4+ stars) with their reviews
SELECT b.title,
    json_agg(
        json_build_object(
            'reviewer',
            r.reviewer_name,
            'rating',
            r.rating
        )
    ) FILTER (
        WHERE r.rating >= 4
    ) AS high_ratings
FROM books b
    LEFT JOIN book_reviews r ON b.book_id = r.book_id
GROUP BY b.book_id,
    b.title;
-- ====================================
-- EXAMPLE 8: json_agg with ORDER BY
-- ====================================
-- Get reviews ordered by rating (highest first)
SELECT b.title,
    json_agg(
        json_build_object(
            'reviewer',
            r.reviewer_name,
            'rating',
            r.rating,
            'comment',
            r.comment
        )
        ORDER BY r.rating DESC
    ) AS ordered_reviews
FROM books b
    LEFT JOIN book_reviews r ON b.book_id = r.book_id
GROUP BY b.book_id,
    b.title;
-- ====================================
-- PRACTICE EXERCISES
-- ====================================
-- Try these on your own:
-- 1. Get all author names from UK as a JSON array
-- 2. Get books published after 1950 with title and year
-- 3. Get average rating per book along with all reviewer names
-- 4. Create a JSON structure with author name and count of books they wrote
-- ====================================
-- KEY TAKEAWAYS
-- ====================================
/*
 1. json_agg() turns multiple rows into a JSON array
 2. Use with GROUP BY to aggregate related data
 3. Combine with json_build_object() to create structured JSON
 4. Can nest json_agg for complex hierarchies
 5. Use FILTER to conditionally include rows
 6. Use ORDER BY inside json_agg to control array order
 7. Returns NULL if no rows (use COALESCE to handle)
 */
-- Handling NULL results: