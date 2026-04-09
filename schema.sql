-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================

\c library_db

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS borrowed_books;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
DROP TABLE IF EXISTS patrons;

-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================


CREATE TABLE patrons (
    patron_id  SERIAL    PRIMARY KEY,
    name       TEXT      NOT NULL,
    email      TEXT      NOT NULL UNIQUE,
    registered BOOLEAN   DEFAULT TRUE
);

CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY, 
    name      TEXT   NOT NULL,
    email     TEXT   NOT NULL UNIQUE
);

CREATE TABLE books (
    book_id   SERIAL  PRIMARY KEY,
    title     TEXT    NOT NULL,
    release   INTEGER NOT NULL,
    rating    INTEGER NOT NULL,
    stock     INTEGER NOT NULL,
    author_id INTEGER REFERENCES authors(author_id)
);

CREATE TABLE borrowed_books (
    borrowed_id SERIAL  PRIMARY KEY,
    patron_id   INTEGER REFERENCES patrons(patron_id),
    book_id     INTEGER REFERENCES books(book_id),
    UNIQUE (patron_id, book_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================


INSERT INTO patrons (name, email, registered) VALUES
    ('Alice Morgan',  'alice.morgan@email.com',  TRUE),
    ('Ben Carter',    'ben.carter@email.com',    TRUE),
    ('Clara Diaz',    'clara.diaz@email.com',    FALSE),
    ('David Kim',     'david.kim@email.com',     TRUE),
    ('Eva Thornton',  'eva.thornton@email.com',  TRUE),
    ('Frank Liu',     'frank.liu@email.com',     FALSE);

-- Authors
INSERT INTO authors (name, email) VALUES
    ('George Orwell',       'george.orwell@authors.com'),
    ('J.K. Rowling',        'jk.rowling@authors.com'),
    ('Toni Morrison',       'toni.morrison@authors.com'),
    ('Haruki Murakami',     'haruki.murakami@authors.com'),
    ('Chimamanda Adichie',  'chimamanda.adichie@authors.com'),
    ('Stephen King',        'stephen.king@authors.com');

-- Books
INSERT INTO books (title, release, rating, stock, author_id) VALUES
    ('1984',                 1949, 5, 3, 1),
    ('Animal Farm',          1945, 4, 5, 1),
    ('Harry Potter',         1997, 5, 4, 2),
    ('Beloved',              1987, 5, 2, 3),
    ('Norwegian Wood',       1987, 4, 6, 4),
    ('The Shining',          1977, 5, 3, 6);

-- Borrowed Books
INSERT INTO borrowed_books (patron_id, book_id) VALUES
    (1, 1), 
    (2, 3),  
    (3, 5), 
    (4, 2), 
    (5, 4), 
    (6, 6); 