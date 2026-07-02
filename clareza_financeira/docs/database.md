# Banco de Dados

Este documento descreve o uso de PostgreSQL e Prisma no projeto Clareza Financeira.

## Stack

- PostgreSQL como banco principal.
- Prisma como ORM e ferramenta de migrations.

## Modelos principais

- `User`
- `Category`
- `Transaction`
- `FinancialGoal`
- `Budget`

## Configuracao

Crie o arquivo `api/.env` com base em `api/.env.example`.

Campos principais:

- `DATABASE_URL`
- `JWT_SECRET`
- `PORT` opcional
- `DIRECT_URL` opcional

## Migrations

Para aplicar as migrations no desenvolvimento local:

```bash
cd api
npm run prisma:migrate
```

Para ambiente de producao:

```bash
cd api
npm run prisma:deploy
```

## Seed

O projeto inclui dados demo para facilitar testes e apresentacao.

```bash
cd api
npm run db:seed
```

Credenciais demo:

- `teste@gmail.com`
- `123456`

## Prisma Studio

Use para inspecionar os dados localmente:

```bash
cd api
npm run prisma:studio
```

## Observacao

O banco foi modelado para suportar o fluxo do app mobile sem acesso direto do cliente ao PostgreSQL.
