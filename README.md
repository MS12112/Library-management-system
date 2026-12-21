# Library Management System (PostgreSQL + Python)

Projeto prático de modelagem de banco de dados, consultas SQL e integração
com Python.

## Objetivo

Simulação de uma biblioteca com usuários, livros, autores, editoras e
empréstimos, incluindo consultas de análise (atrasos, ranking, livros nunca
emprestados etc.) e um programa em Python que lê os dados do banco.

## Diagrama Entidade-Relacionamento (DER)

![DER do Sistema de Biblioteca](Sistema_Biblioteca/sql_docs/img/diagrama_der_biblioteca.png)

## Tecnologias

- SQL e PostgreSQL
- DBeaver
- Python 3 (`psycopg2`, `python-dotenv`)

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

- `Sistema_Biblioteca/sql_docs/01_create_tables.sql`: criação das tabelas e índices
- `Sistema_Biblioteca/sql_docs/02_inserts.sql`: dados de exemplo
- `Sistema_Biblioteca/sql_docs/03_queries.sql`: consultas
- `Sistema_Biblioteca/python_docs/`: código Python (`db.py`, `main.py`)

## Como executar

1. Crie um banco chamado `biblioteca` no PostgreSQL.
2. Execute, nessa ordem, os scripts de `sql_docs/`: `01_create_tables.sql`, `02_inserts.sql` e `03_queries.sql`.
3. Em `python_docs/`, crie um arquivo `.env` (não versionado) com:

```
DB_HOST=localhost
DB_PORT=5432
DB_NAME=biblioteca
DB_USER=seu_usuario
DB_PASSWORD=sua_senha
```

4. Crie o ambiente virtual e instale as dependências:

```
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install psycopg2-binary python-dotenv
```

5. Rode `python main.py` para listar os empréstimos ativos.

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
- Conexão Python com PostgreSQL e variáveis de ambiente

## Aprendizados

- Modelagem relacional e integridade referencial
- Padronização de nomenclatura (inglês, snake_case)
- Separação entre data prevista e data real de devolução
- Consultas do básico ao intermediário
- Uso de Git, `.gitignore` e ambiente virtual

## Próximos passos

- [x] Conexão Python com o banco e listagem de empréstimos ativos
- [ ] Listagem de empréstimos atrasados
- [ ] Cadastro de usuários e registro de empréstimos e devoluções
- [ ] Menu de terminal
- [ ] Testes das regras de empréstimo
