-- ============================================================
-- City Library: SQL Queries (MySQL)
-- Database: city_library | Table: books (20 rows)
-- Columns: book_id, title, author, genre, year_published,
--          available (1 = on shelf, 0 = on loan), copies_total, copies_on_loan
-- Run city_library_seed.sql first to create and fill the table.
-- ============================================================

USE city_library;

-- ------------------------------------------------------------
-- 1. SELECT and DISTINCT
-- ------------------------------------------------------------

-- 1a. All titles and authors, with column aliases (expected: 20 rows)
SELECT title  AS 'Book Title',
       author AS 'Author'
FROM books;

-- 1b. Distinct genres (expected: 4 rows - Fiction, Science, History, Non-Fiction)
SELECT DISTINCT genre AS 'Genre'
FROM books;

-- ------------------------------------------------------------
-- 2. WHERE and comparison operators
-- ------------------------------------------------------------

-- 2a. Published after 2000 (> excludes the year 2000 itself; expected: 6 rows)
SELECT * FROM books
WHERE year_published > 2000;

-- 2b. Every copy is on loan (>= also catches bad data where loans exceed total; expected: 7 rows)
SELECT * FROM books
WHERE copies_on_loan >= copies_total;

-- 2c. Not currently available (a single = is the SQL equality operator; expected: 7 rows)
-- Returns the same seven books as 2b, a useful consistency check.
SELECT * FROM books
WHERE available = 0;

-- ------------------------------------------------------------
-- 3. Logic operators: AND, OR, IN
-- ------------------------------------------------------------

-- 3a. Available Fiction published before 1990 (expected: 7 rows; Americanah is excluded, 2013)
SELECT * FROM books
WHERE genre = 'Fiction'
  AND year_published < 1990
  AND available = 1;

-- 3b. Science books, or books with more than 3 copies (expected: 16 rows)
-- AND is evaluated before OR; no brackets are needed here because only OR is used.
SELECT * FROM books
WHERE genre = 'Science'
   OR copies_total > 3;

-- 3c. Why IN does not fit 3b: IN replaces several equality tests on ONE column,
-- e.g. genre IN ('Science', 'History'). A range test such as copies_total > 3
-- cannot be turned into IN without hard-coding values, which breaks for new data.
SELECT * FROM books
WHERE genre IN ('Science', 'History');

-- Brackets matter when AND and OR are mixed:
-- "Fiction, and either published before 1900 or on loan"
SELECT * FROM books
WHERE genre = 'Fiction'
  AND (year_published < 1900 OR available = 0);

-- ------------------------------------------------------------
-- 4. LIKE and wildcards
-- ------------------------------------------------------------

-- 4a. Titles containing 'war' anywhere (case-insensitive by default; expected: 2 rows)
-- Note: %war% also matches inside words such as 'Award' or 'Toward'.
SELECT * FROM books
WHERE title LIKE '%war%';

-- 4b. Authors whose SURNAME starts with M (expected: 0 rows)
-- The space before M makes the pattern match the start of a later word.
SELECT * FROM books
WHERE author LIKE '% M%';

-- The obvious pattern 'M%' is wrong here: it returns Marcus Webb and Marcus Aurelius,
-- whose FIRST names start with M (2 unintended rows).
SELECT * FROM books
WHERE author LIKE 'M%';

-- More precise: treat the last word of the name as the surname (expected: 0 rows)
SELECT * FROM books
WHERE SUBSTRING_INDEX(author, ' ', -1) LIKE 'M%';
