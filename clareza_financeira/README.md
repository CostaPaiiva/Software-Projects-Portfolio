# Clareza Financeira

Este é o repositório oficial do projeto de portfólio "Clareza Financeira".

## Visão do Projeto

O Clareza Financeira é um aplicativo de finanças pessoais projetado para ajudar os usuários a obterem clareza sobre sua vida financeira. Ele oferece ferramentas para rastreamento de despesas, criação de orçamentos, definição de metas e visualização de insights.

## Arquitetura

O projeto é construído em uma arquitetura monorepo com as seguintes partes:

-   **/mobile**: O aplicativo móvel desenvolvido em Flutter.
-   **/api**: A API backend construída com Node.js, Express, TypeScript, Prisma e Neon PostgreSQL.
-   **/docs**: A documentação do projeto.

**Regra de Ouro**: O aplicativo Flutter (`/mobile`) **NUNCA** se conectará diretamente ao banco de dados. Toda a comunicação deve passar pela API (`/api`).
