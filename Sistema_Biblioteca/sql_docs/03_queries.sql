-- Livros por autor
SELECT b.title, a.name
FROM authors a
JOIN book_authors ba
    ON a.id = ba.author_id
JOIN books b
    ON b.id = ba.book_id
ORDER BY a.name, b.title;

-- Quantidade de livros por editora (inclui editoras com 0 livros)
SELECT p.name, COUNT(b.id) AS book_count
FROM publishers p
LEFT JOIN books b
    ON b.publisher_id = p.id
GROUP BY p.name
ORDER BY book_count DESC, p.name;

-- Usuários com empréstimos ativos
SELECT DISTINCT u.name
FROM users u
JOIN loans l
    ON l.user_id = u.id
WHERE l.status = 'ATIVO'
ORDER BY u.name;

-- Livros atualmente emprestados
SELECT b.title
FROM books b
JOIN loans l
    ON l.book_id = b.id
WHERE l.status = 'ATIVO'
ORDER BY b.title;

-- Quantidade de livros por ano de publicação
SELECT b.publication_year, COUNT(b.id) AS book_count
FROM books b
GROUP BY b.publication_year
ORDER BY b.publication_year DESC;

-- Quantidade de empréstimos por usuário (inclui usuários com 0 empréstimos)
SELECT u.name, COUNT(l.id) AS loan_count
FROM users u
LEFT JOIN loans l
    ON l.user_id = u.id
GROUP BY u.name
ORDER BY loan_count DESC, u.name;

-- VIEW: empréstimos ativos prontos para reutilizar
CREATE VIEW vw_active_loans AS
SELECT u.name AS user_name, b.title,

-- CASE
-- HAVING
-- SUBQUERY
