# Clareza Financeira

Clareza Financeira e um projeto de portfolio full-stack para gestao de financas pessoais, construido com Flutter no mobile e Node.js + Express + Prisma no backend.

## O que o projeto entrega

- Autenticacao com cadastro, login e recuperacao de senha.
- CRUD de transacoes, categorias, orcamentos e metas.
- Dashboard com saldo, ultimas transacoes, grafico de despesas e evolucao mensal.
- Telas demonstrativas para fluxos que sao apenas visuais no portfolio.

## Arquitetura

- `mobile/`: app Flutter.
- `api/`: API REST em Node.js.
- `api/prisma/`: schema, seed e migrations do banco.
- `docs/`: documentacao tecnica e guias de teste.

Regra principal:

- O Flutter consome apenas a API.
- O app nao conecta direto no Neon.
- A connection string do banco existe somente no backend, via `.env`.

## Stack

- Flutter e Dart
- Node.js, Express e TypeScript
- Prisma
- PostgreSQL no Neon
- JWT, bcrypt, Zod, Provider e fl_chart

## Estrutura de publicacao

O repositorio foi organizado para ser publicado de forma segura:

- `.env` nao deve ser versionado.
- Existe um `.env.example` para a API.
- Migrations do Prisma estao versionadas.
- Seed de dados demo esta disponivel.
- As telas demonstrativas aparecem no app, mas nao executam integracoes reais.

## Como executar localmente

### 1. API

```bash
cd api
npm install
cp .env.example .env
```

Preencha o `.env` com:

- `DATABASE_URL`: string de conexao do seu banco PostgreSQL no Neon ou localmente.
- `JWT_SECRET`: chave secreta longa e aleatoria.

Depois execute:

```bash
npm run prisma:migrate
npm run db:seed
npm run dev
```

A API sobe em `http://localhost:3333`.

### 2. Mobile

```bash
cd ../mobile
flutter pub get
flutter run
```

Se estiver rodando fora do Android emulator, sobrescreva a base URL:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:3333
```

## Credenciais demo

- Email: `demo@example.com`
- Senha: `123456`

## Verificacao antes do GitHub

- `.env` nao esta no Git.
- `.env.example` existe.
- Nenhuma connection string real esta hardcoded.
- A API roda localmente.
- Migrations existem.
- Seed funciona.
- Login e cadastro funcionam.
- CRUDs principais funcionam.
- Dashboard carrega.
- Metas e orcamentos funcionam.
- Telas demonstrativas aparecem sem executar funcao real.
- README esta pronto para apresentacao.
- `.gitignore` cobre arquivos de ambiente e artefatos gerados.

## Prints e demo

Sugestao de screenshots para `docs/images/`:

- Dashboard
- Transacoes
- Orcamentos
- Metas
- Tela de login

Sugestao de ordem para o video demo:

1. Login.
2. Dashboard.
3. Criacao de transacao.
4. Criacao de categoria.
5. Orcamento mensal.
6. Meta financeira.
7. Telas demonstrativas.

## Notas finais

Este repositorio esta preparado para GitHub publico desde que o `.env` real permaneeca fora do controle de versao e a API seja configurada com um banco valido.
