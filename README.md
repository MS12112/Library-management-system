# Sistema de Biblioteca - SQL

Projeto prático para estudo de SQL e modelagem de banco de dados.

## Objetivo

Simulação de um banco de dados de biblioteca com usuários, livros, autores,
editoras e empréstimos, incluindo consultas de análise (atrasos, ranking,
livros nunca emprestados etc.).

## Diagrama Entidade-Relacionamento (DER)

![DER do Sistema de Biblioteca](Sistema_Biblioteca/diagrama_der_biblioteca.png)

## Tecnologias

- SQL
- PostgreSQL
- DBeaver

## Estrutura do Banco

### users
- id (PK)
- name
- email (UNIQUE)
- cpf (UNIQUE, 11 dígitos numéricos)
- phone (UNIQUE)

### publishers
- id (PK)
- name (UNIQUE)

### authors
- id (PK)
- name

### books
- id (PK)
- title
- publisher_id (FK → publishers)
- publication_year
- isbn (UNIQUE)

### book_authors
- book_id (PK, FK → books)
- author_id (PK, FK → authors)

Relacionamento N:N entre livros e autores, com chave primária composta.

### loans
- id (PK)
- user_id (FK → users)
- book_id (FK → books)
- loan_date
- due_date (data prevista de devolução)
- return_date (data real; NULL enquanto
