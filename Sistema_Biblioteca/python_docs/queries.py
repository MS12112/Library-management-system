from db import get_connection

## Consulta de Empréstimos Ativos
def list_active_loans():
    query = """
        SELECT u.name, b.title, l.due_date
        FROM loans l
        JOIN users u ON u.id = l.user_id
        JOIN books b ON b.id = l.book_id
        WHERE l.status = 'ATIVO'
        ORDER BY l.due_date;
    """

    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(query)

            for name, title, due_date in cur.fetchall():
                print(f"{name} | {title} | vence em {due_date}")
                
## =================================================================##
## Consulta de Livros por Autor
def books_author():
    query = """
        SELECT b.title, a.name
        FROM authors a
        JOIN book_authors ba
            ON a.id = ba.author_id
        JOIN books b
            ON b.id = ba.book_id
        ORDER BY a.name, b.title;
    """

    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(query)

            for title, name in cur.fetchall():
                print(f"{title} | {name}")
from db import get_connection

## =================================================================##
## Quantidade de livros por ano de publicação
def count_books_by_publication_year():

	query = """
		SELECT b.publication_year, COUNT(b.id) AS book_count
		FROM books b
		GROUP BY b.publication_year
		ORDER BY b.publication_year DESC;

	"""

	with get_connection() as conn:
		with conn.cursor() as cur:
			cur.execute(query)

			for publication_year, book_count in cur.fetchall():
				print(f"{publication_year} | {book_count}")

## =================================================================##
## Busca um livro pelo id e mostra o título
def find_book(book_id):

	query = """
		SELECT title
		FROM books
		WHERE id = %s
	"""

	with get_connection() as conn:
		with conn.cursor() as cur:
			cur.execute(query, (book_id, ))

			for (title, )in cur.fetchall():
				print(title)
