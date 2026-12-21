from db import get_connection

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

if __name__ == "__main__":
    list_active_loans()
