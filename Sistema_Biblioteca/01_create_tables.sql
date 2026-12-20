CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL
        CHECK (cpf ~ '^[0-9]{11}$'),
    phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE publishers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    publisher_id INTEGER NOT NULL,
    publication_year SMALLINT NOT NULL,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    FOREIGN KEY (publisher_id) REFERENCES publishers(id)
);

-- N:N relationship between books and authors
CREATE TABLE book_authors (
    book_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(id),
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE loans (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,  -- NULL until the book is returned
    status TEXT NOT NULL DEFAULT 'ATIVO'
        CHECK (status IN ('ATIVO', 'DEVOLVIDO')),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (book_id) REFERENCES books(id),
    CHECK (due_date >= loan_date),
    CHECK (
        (status = 'ATIVO' AND return_date IS NULL)
        OR (status = 'DEVOLVIDO' AND return_date IS NOT NULL)
    )
);

-- Indexes
CREATE INDEX idx_loans_user   ON loans(user_id);
CREATE INDEX idx_loans_book   ON loans(book_id);
CREATE INDEX idx_loans_status ON loans(status);
