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
- return_date (data real; NULL enquanto não devolvido)
- status

## Regras de Negócio

- CPF, e-mail, telefone e ISBN únicos
- CPF aceita apenas 11 dígitos numéricos
- Status do empréstimo: `ATIVO` ou `DEVOLVIDO`
- Empréstimo `ATIVO` não tem `return_date`; `DEVOLVIDO` exige `return_date`
- A data prevista não pode ser anterior à data do empréstimo
- "Atrasado" não é um status armazenado: é calculado na consulta
  (`status = 'ATIVO' AND due_date < CURRENT_DATE`), evitando dados
  desatualizados

## Estrutura do Repositório

- `sql/01_schema.sql`: criação das tabelas e índices
- `sql/02_seed.sql`: dados de exemplo
- `sql/03_queries.sql`: consultas

## Conceitos Aplicados

- PRIMARY KEY, FOREIGN KEY e chave primária composta
- Relacionamento N:N
- UNIQUE, NOT NULL, DEFAULT e CHECK (incluindo regex)
- INNER JOIN e LEFT JOIN
- GROUP BY e HAVING
- CASE
- VIEW
- Subquery (`NOT EXISTS`)
- Índices

## Aprendizados

- Modelagem relacional e integridade referencial
- Padronização de nomenclatura (inglês, snake_case)
- Separação entre data prevista e data real de devolução
- Consultas do básico ao intermediário

## Próximos passos

- [ ] Integração com Python (`psycopg2`)
- [ ] Menu de cadastro e empréstimo no terminal
- [ ] Testes das regras de empréstimo
