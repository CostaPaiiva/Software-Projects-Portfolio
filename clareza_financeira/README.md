# Clareza Financeira

![Status](https://img.shields.io/badge/status-em%20desenvolvimento-0A2540?style=for-the-badge)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Prisma](https://img.shields.io/badge/Prisma-2D3748?style=for-the-badge&logo=prisma&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)

Sistema mobile de finanças pessoais com foco em apresentação premium, navegação simples e arquitetura completa com Flutter, Node.js e PostgreSQL.

## Visão Geral

O Clareza Financeira foi desenvolvido como um projeto de portfólio com aparência de produto real. A proposta é combinar UI refinada, fluxo de uso claro e backend estruturado para demonstrar domínio de app mobile, API e banco de dados.

## Destaques

- Dashboard com saldo, despesas, evolução mensal e últimas transações.
- CRUD de transações, categorias, orçamentos e metas.
- Seções visuais para insights, pagamentos, comprovantes, integração bancária e notificações.
- Autenticação com login, cadastro e recuperação de senha.
- Persistência segura de token no app mobile.
- Integração com API REST e banco PostgreSQL via Prisma.

## Stack

### Mobile

- Flutter
- Dart
- Provider
- `flutter_secure_storage`
- `intl`
- `fl_chart`
- `google_fonts`
- `http`

### Backend

- Node.js
- Express
- TypeScript
- Prisma
- JWT
- bcryptjs
- Zod
- date-fns

### Infraestrutura

- PostgreSQL
- Neon
- Render

## Arquitetura

```text
Flutter App -> API REST (Node.js) -> Prisma ORM -> PostgreSQL (Neon)
```

O app mobile consome a API por HTTP e nunca conecta diretamente ao banco.

## Fluxos Principais

- Entrar e criar conta.
- Visualizar dashboard financeiro.
- Criar, editar e excluir transações.
- Gerenciar categorias.
- Controlar orçamentos mensais.
- Acompanhar metas.
- Explorar telas demo com visual de produto pronto.

## Dados Demo

O projeto inclui fallback visual com dados demo para manter a experiência estável mesmo sem backend respondendo.

Inclui demo para:

- Dashboard
- Orçamentos
- Metas
- Pagamentos
- Comprovantes
- Integração bancária
- Notificações
- Insights

## Como Rodar

### 1. Backend

```bash
cd api
npm install
cp .env.example .env
```

Configure o arquivo `api/.env` com:

- `DATABASE_URL`
- `JWT_SECRET`
- `PORT` opcional, padrão `3333`

Depois rode:

```bash
npm run prisma:migrate
npm run db:seed
npm run dev
```

### 2. Mobile

```bash
cd mobile
flutter pub get
flutter run
```

Para apontar para outra API:

```bash
flutter run --dart-define=API_BASE_URL=http://192.168.1.13:3333
```

No Android emulador, `10.0.2.2` é o host padrão para acessar a máquina local.

## Credenciais Demo

Use a conta criada no seed do banco:

- E-mail: `teste@gmail.com`
- Senha: `123456`

## Estrutura

```text
.
|-- api/                 # Backend, Prisma, seed e migrations
|-- mobile/              # App Flutter
|-- docs/                # Documentação técnica e guias
`-- README.md
```

## Screenshots

Espaço reservado para as imagens do app.

Quando você enviar as fotos, eu posso montar esta seção assim:

```md
![Login](docs/images/login.png)
![Dashboard](docs/images/dashboard.png)
![Transações](docs/images/transactions.png)
![Orçamentos](docs/images/budgets.png)
![Metas](docs/images/goals.png)
```

## Observações

- O projeto foi pensado para apresentação de portfólio.
- O `.env` real não deve ser versionado.
- A URL da API deve ser ajustada via `API_BASE_URL` quando necessário.
- As telas demo foram mantidas visuais por design.
