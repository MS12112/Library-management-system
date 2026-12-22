from queries import list_active_loans, books_author


def main():
    print("=== EMPRÉSTIMOS ATIVOS ===")
    list_active_loans()

    print("\n=== LIVROS POR AUTOR ===")
    books_author()


if __name__ == "__main__":
    main()