# Clareza Financeira
Sistema de controle financeiro pessoal.

Este repositorio e o projeto de portfolio "Clareza Financeira".

## Status

O projeto ainda esta em construcao. A estrutura inicial ja existe, mas o produto segue em evolucao e algumas funcionalidades ainda estao sendo implementadas.

## Visao do Projeto

O Clareza Financeira e um aplicativo de financas pessoais para ajudar os usuarios a organizar despesas, criar orcamentos, definir metas e acompanhar insights financeiros.

## Arquitetura

O projeto segue uma arquitetura monorepo com as seguintes partes:

- `mobile`: aplicativo Flutter.
- `api`: backend em Node.js, Express, TypeScript, Prisma e Neon PostgreSQL.
- `docs`: documentacao do projeto.

Regra principal: o app Flutter (`mobile`) nunca se conecta diretamente ao banco de dados. Toda comunicacao deve passar pela API (`api`).

## Stack Tecnologico

- App mobile: Flutter
- Backend: Node.js, Express, TypeScript
- Banco de dados: Neon PostgreSQL
- ORM: Prisma
- Autenticacao: JWT + bcrypt

## Funcionalidades

### Em desenvolvimento

- Login e cadastro de usuarios.
- CRUD de categorias de despesas e receitas.
- CRUD de receitas e despesas.
- Dashboard financeiro com resumos e graficos.
- Metas financeiras.
- Orcamentos mensais.
- Insights baseados nos dados do usuario.

### Funcionalidades visuais

As funcionalidades abaixo tem telas e componentes visuais, mas algumas acoes podem estar desabilitadas ou exibir uma mensagem de "Funcionalidade em breve":

- Pagamentos e assinaturas.
- Upload de comprovantes.
- Integracao bancaria (Open Finance).
- Notificacoes push.
