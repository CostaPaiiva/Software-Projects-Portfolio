# Arquitetura do Projeto Clareza Financeira

Este documento resume a arquitetura atual do projeto e o papel de cada camada.

## Visao geral

```text
Flutter App -> API REST (Node.js/Express) -> Prisma ORM -> PostgreSQL (Neon)
```

O app mobile nunca acessa o banco diretamente. Toda leitura e escrita passam pela API.

## Estrutura do monorepo

- `api/`: backend em Node.js com TypeScript, Prisma e PostgreSQL.
- `mobile/`: aplicativo Flutter com telas, providers, temas e widgets.
- `docs/`: documentacao tecnica e material de apoio.

## Camadas principais

### Mobile

Responsavel pela interface, navegacao, estados de tela e consumo da API.

### API

Centraliza autenticacao, regras de negocio, validacao de dados e acesso ao banco.

### Banco

Armazena usuarios, categorias, transacoes, metas e orcamentos.

## Regras de integracao

- A API e exposta em `/api`.
- A autenticacao usa JWT.
- O acesso as rotas protegidas depende de `Authorization: Bearer <token>`.
- A string de conexao do banco fica apenas no backend.

## Variaveis importantes

- `DATABASE_URL`
- `DIRECT_URL` opcional
- `JWT_SECRET`
- `PORT`

## Objetivo de arquitetura

A base foi desenhada para ser simples de evoluir, segura para uso em portfolio e preparada para receber novas telas e regras sem alterar o desenho geral do sistema.
