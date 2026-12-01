CREATE OR REPLACE TABLE books (
    book_id INT,
    title STRING,
    genre STRING,
    price INT,
    copies_left INT,
    publisher_city STRING
);

SELECT * FROM books;


INSERT INTO books VALUES
(401, 'SQL Basics', 'Tech', 450, 25, 'Chennai'),
(402, 'Tamil Proverbs', 'Culture', 300, 40, 'Madurai'),
(403, 'Cloud Guide', 'Tech', 750, NULL, 'Bengaluru'),
(404, 'Morning Habit', 'Self-Help', 250, 12, 'Coimbatore'),
(405, 'Folk Tales', 'Culture', 300, 0, 'Chennai'),
(406, 'Focus Deeply', 'Self-Help', 550, 18, NULL);

-- Question 1: Read All Rows and Columns (SELECT *)
-- Problem: Fetch all columns and rows from the books table.
SELECT * FROM books;


-- Question 2: Unique Genres (DISTINCT)
-- Problem: List all distinct genres in the books table.
SELECT DISTINCT genre
FROM books;


-- Question 3: Filter by Exact Genre (WHERE)
-- Problem: Find all books in the Culture genre.
SELECT *
FROM books
WHERE genre = 'Culture';


-- Question 4: Combine Conditions with AND
-- Problem: Find Self-Help books whose price is less than 400.
SELECT title, price
FROM books
WHERE genre = 'Self-Help' AND price < 400;


-- Question 5: Sort Lowest to Highest (ORDER BY ASC)
-- Problem: Display all books sorted by price from lowest to highest.
SELECT * FROM books
ORDER BY price ASC;


-- Question 6: Either Condition True (OR)
-- Problem: List books that are either in Tech or cost 300 or less.
SELECT * FROM books
WHERE genre = 'Tech' OR price < 300;


-- Question 7: Exclude a Genre (NOT)
-- Problem: Find all books that are not in the Tech genre.
SELECT * FROM books
WHERE genre != 'Tech';


-- Question 8: Top 2 Priciest Books (ORDER BY DESC + LIMIT)
-- Problem: Retrieve the 2 most expensive books.
SELECT * FROM books
ORDER BY price DESC
LIMIT 2;


-- Question 9: Unknown Stock (IS NULL)
-- Problem: Find all books where copies_left is NULL.
SELECT book_id, title, copies_left
FROM books
WHERE copies_left IS NULL;


-- Question 10: Column Aliases (AS)
-- Problem: Show title as book_title and price as cover_price_inr.
SELECT title AS book_title, price AS cover_price_inr
FROM books;


-- Question 11: Out-of-Stock or Unknown Stock (WHERE + IS NULL + OR)
-- Scenario: Bookstore staff want books with 0 copies left or unknown stock (NULL) so they can check with distributors.
SELECT * FROM books
WHERE copies_left = 0 OR copies_left IS NULL;


-- Question 12: Filtered Bestseller Candidate List (WHERE + AND + ORDER BY + LIMIT + Alias)
-- Scenario: A store manager wants up to 2 books with copies_left >= 15 and a known publisher_city (IS NOT NULL), sorted by copies_left descending, with title aliased as available_book.
SELECT title AS available_book,
       copies_left,
       publisher_city
FROM books
WHERE copies_left >= 15
  AND publisher_city IS NOT NULL
ORDER BY copies_left DESC
LIMIT 2;

-- Question 13: Interview Question — 0 vs. NULL in copies_left
-- Scenario: In an interview, you are asked why WHERE copies_left > 0 returns Folk Tales (0)? No—wait: why does WHERE copies_left > 0 exclude Folk Tales (0) and Cloud Guide (NULL)?
SELECT title, copies_left
FROM books
WHERE copies_left > 0;


-- Question 14: Interview Question — Multiple Columns in ORDER BY
-- Scenario: An interviewer asks how to sort books by price ascending first, and when two books share the same price (300), sort them by title descending (Z to A).
SELECT title, price
FROM books
ORDER BY price ASC, title DESC;


-- Question 15: Interview Question — Why WHERE Cannot Use LIMIT Directly
-- Scenario: An interviewer asks why SELECT title, price FROM books WHERE LIMIT 3; is invalid SQL syntax.
SELECT title, price
FROM books
LIMIT 3;   
