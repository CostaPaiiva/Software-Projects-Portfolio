# Banco de Dados

Este documento descreve o uso de PostgreSQL e Prisma no projeto Clareza Financeira.

## Stack

- **Banco de Dados:** PostgreSQL (gerenciado pelo Neon).
- **ORM:** Prisma, para abstração do banco, migrations e type-safety.

## Diagrama de Entidade-Relacionamento (ERD)

```mermaid
erDiagram
    User {
        String id PK
        String name
        String email UK
        String passwordHash
        DateTime createdAt
        DateTime updatedAt
    }

    Category {
        String id PK
        String name
        TransactionType type
        String icon
        String color
        String userId FK
        DateTime createdAt
        DateTime updatedAt
    }

    Transaction {
        String id PK
        String title
        Decimal amount
        TransactionType type
        DateTime transactionDate
        String description
        String userId FK
        String categoryId FK
        DateTime createdAt
        DateTime updatedAt
    }

    FinancialGoal {
        String id PK
        String title
        Decimal targetAmount
        Decimal currentAmount
        DateTime deadline
        String userId FK
        DateTime createdAt
        DateTime updatedAt
    }

    Budget {
        String id PK
        Int month
        Int year
        Decimal limitAmount
        String userId FK
        String categoryId FK
        DateTime createdAt
        DateTime updatedAt
    }

    User ||--o{ Category : "tem"
    User ||--o{ Transaction : "realiza"
    User ||--o{ FinancialGoal : "define"
    User ||--o{ Budget : "estabelece"
    Category ||--o{ Transaction : "classifica"
    Category ||--o{ Budget : "é base para"
```

## Modelos e Campos

Abaixo estão os detalhes de cada modelo de dados gerenciado pelo Prisma.

### `User`

Armazena as informações de autenticação e dados pessoais do usuário.

| Campo        | Tipo     | Descrição                                 |
| :----------- | :------- | :---------------------------------------- |
| `id`         | `String` | ID único do usuário (UUID)                |
| `name`       | `String` | Nome do usuário                           |
| `email`      | `String` | E-mail de login (único)                   |
| `passwordHash`| `String` | Senha criptografada                       |
| `createdAt`  | `DateTime` | Data de criação do registro               |
| `updatedAt`  | `DateTime` | Data da última atualização                |

### `Category`

Define as categorias de transações (receitas ou despesas) que o usuário pode criar.

| Campo        | Tipo              | Descrição                                 |
| :----------- | :---------------- | :---------------------------------------- |
| `id`         | `String`          | ID único da categoria (UUID)              |
| `name`       | `String`          | Nome da categoria (ex: "Salário", "Lazer")|
| `type`       | `TransactionType` | `INCOME` (receita) ou `EXPENSE` (despesa) |
| `icon`       | `String?`         | Ícone associado (opcional)                |
| `color`      | `String?`         | Cor associada (opcional)                  |
| `userId`     | `String`          | Chave estrangeira para `User`             |
| `createdAt`  | `DateTime`        | Data de criação do registro               |
| `updatedAt`  | `DateTime`        | Data da última atualização                |

### `Transaction`

Registra cada movimentação financeira (receita ou despesa) do usuário.

| Campo           | Tipo              | Descrição                                 |
| :-------------- | :---------------- | :---------------------------------------- |
| `id`            | `String`          | ID único da transação (UUID)              |
| `title`         | `String`          | Título da transação                       |
| `amount`        | `Decimal`         | Valor da transação                        |
| `type`          | `TransactionType` | `INCOME` (receita) ou `EXPENSE` (despesa) |
| `transactionDate`| `DateTime`       | Data em que a transação ocorreu           |
| `description`   | `String?`         | Descrição adicional (opcional)            |
| `userId`        | `String`          | Chave estrangeira para `User`             |
| `categoryId`    | `String?`         | Chave estrangeira para `Category` (opcional) |
| `createdAt`     | `DateTime`        | Data de criação do registro               |
| `updatedAt`     | `DateTime`        | Data da última atualização                |

### `FinancialGoal`

Permite que o usuário defina metas financeiras com um valor alvo.

| Campo         | Tipo       | Descrição                                 |
| :------------ | :--------- | :---------------------------------------- |
| `id`          | `String`   | ID único da meta (UUID)                   |
| `title`       | `String`   | Nome da meta (ex: "Viagem", "Carro novo") |
| `targetAmount`| `Decimal`  | Valor total a ser alcançado               |
| `currentAmount`| `Decimal` | Valor já poupado para a meta              |
| `deadline`    | `DateTime?`| Prazo final para a meta (opcional)        |
| `userId`      | `String`   | Chave estrangeira para `User`             |
| `createdAt`   | `DateTime` | Data de criação do registro               |
| `updatedAt`   | `DateTime` | Data da última atualização                |

### `Budget`

Define um limite de gastos mensal para uma categoria específica.

| Campo       | Tipo      | Descrição                                 |
| :---------- | :-------- | :---------------------------------------- |
| `id`        | `String`  | ID único do orçamento (UUID)              |
| `month`     | `Int`     | Mês do orçamento (1-12)                   |
| `year`      | `Int`     | Ano do orçamento                          |
| `limitAmount`| `Decimal`| Valor máximo para gastar na categoria     |
| `userId`    | `String`  | Chave estrangeira para `User`             |
| `categoryId`| `String?` | Chave estrangeira para `Category` (opcional) |
| `createdAt` | `DateTime`| Data de criação do registro               |
| `updatedAt` | `DateTime`| Data da última atualização                |

---

## Gerenciamento do Banco

### Configuração

Crie o arquivo `api/.env` com base em `api/.env.example`.

Campos principais:

- `DATABASE_URL`: String de conexão do PostgreSQL.
- `DIRECT_URL`: String de conexão para o Prisma Data Proxy (opcional).
- `JWT_SECRET`: Chave secreta para geração de tokens JWT.
- `PORT`: Porta da API (padrão: 3000).

### Migrations

Para aplicar as migrations no desenvolvimento local:

```bash
cd api
npm run prisma:migrate
```

Para ambiente de produção:

```bash
cd api
npm run prisma:deploy
```

### Seed

O projeto inclui dados demo para facilitar testes e apresentação.

```bash
cd api
npm run db:seed
```

Credenciais demo:

- **E-mail:** `teste@gmail.com`
- **Senha:** `123456`

### Prisma Studio

Use para inspecionar os dados localmente:

```bash
cd api
npm run prisma:studio
```
