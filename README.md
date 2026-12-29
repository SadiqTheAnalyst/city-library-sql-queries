# City Library: SQL Queries (MySQL)

A set of MySQL queries against a city library database, covering data retrieval, filtering, logical conditions and pattern matching. Each query lists the number of rows it should return, so the output can be checked and not just run.

## Database

One table, `books`, with 20 rows:

`book_id`, `title`, `author`, `genre`, `year_published`, `available` (1 = on shelf, 0 = on loan), `copies_total`, `copies_on_loan`

## What the queries cover

1. **SELECT and DISTINCT:** all titles and authors with column aliases, and the distinct genres (4).
2. **WHERE and comparison operators:** books published after 2000 (6), books with every copy on loan (7), and books not currently available (7).
3. **AND, OR and IN:** available Fiction published before 1990 (7), Science books or books with more than 3 copies (16), and when brackets are needed.
4. **LIKE and wildcards:** titles containing "war" (2) and authors whose surname starts with M (0).

## Checks and lessons

- Two different queries (copies on loan >= copies total, and available = 0) return the same seven books, which confirms the availability flag and the loan counts agree.
- `AND` is evaluated before `OR`, so mixed conditions need brackets to mean what they say.
- `IN` only replaces several equality tests on one column. A range such as `copies_total > 3` does not convert to `IN` without hard-coding values that break when the data changes.
- The obvious pattern `LIKE 'M%'` on the author column returns two books whose authors have a first name starting with M. A surname search needs `LIKE '% M%'` or `SUBSTRING_INDEX(author, ' ', -1) LIKE 'M%'`, and correctly returns 0 rows.
- `LIKE '%war%'` matches the letters anywhere, so it would also match words such as "Award".

## Files

- `city_library_seed.sql`: creates the `city_library` database and fills the `books` table.
- `city_library_queries.sql`: all queries, with comments and expected row counts.

## How to run

Open MySQL Workbench, run `city_library_seed.sql`, then run the queries in `city_library_queries.sql` one at a time (Ctrl + Enter).

## Author

Abdulrahim
LinkedIn: [your LinkedIn link]
Portfolio: [your portfolio link]
