# Clareza Financeira

![Status](https://img.shields.io/badge/status-em%20desenvolvimento-0A2540?style=for-the-badge)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Prisma](https://img.shields.io/badge/Prisma-2D3748?style=for-the-badge&logo=prisma&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)

Clareza Financeira e um aplicativo mobile de controle financeiro com interface premium, dados demo, fluxo completo de navegacao e integracao entre app, API e banco de dados. O projeto foi desenhado para demonstrar uma experiencia realista de produto, com foco em organizacao, clareza visual e escalabilidade.

## Visao Geral

O aplicativo centraliza receitas, despesas, metas, orcamentos e insights em uma experiencia mobile moderna. A proposta e unir boa apresentacao visual com uma arquitetura pratica, facilitando testes, evolucao e eventual uso comercial.

## Principais Recursos

- Dashboard com saldo, receitas, despesas, evolucao mensal e ultimas transacoes.
- Cadastro e gerenciamento de transacoes, categorias, orcamentos e metas.
- Telas de apoio para pagamentos, comprovantes, integracao bancaria e notificacoes.
- Area de insights com indicadores e mensagens de acompanhamento financeiro.
- Autenticacao com login, cadastro e recuperacao de acesso.
- Integracao com API REST e persistencia em PostgreSQL via Prisma.
- Dados demo para manter a experiencia funcional mesmo sem backend ativo.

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

O app acessa os dados somente pela API. Nao ha conexao direta do mobile com o banco.

## Fluxos Principais

- Entrar e criar conta.
- Consultar dashboard financeiro.
- Criar, editar e remover transacoes.
- Gerenciar categorias.
- Acompanhar orcamentos mensais.
- Monitorar metas.
- Explorar telas complementares com dados demo.

## Dados Demo

O projeto inclui dados de apoio para telas e cards que podem ser exibidos mesmo quando a API nao responde ou ainda nao foi configurada.

Telas com suporte a demo:

- Dashboard
- Transacoes
- Metas
- Orcamentos mensais
- Pagamentos
- Comprovantes
- Integracao bancaria
- Notificacoes
- Insights

## Capturas de Tela

Se quiser exibir imagens no README, coloque os arquivos em `docs/images/` e use nomes consistentes como:

- `docs/images/login.png`
- `docs/images/dashboard.png`
- `docs/images/transacoes.png`
- `docs/images/orcamentos.png`
- `docs/images/metas.png`
- `docs/images/mais-opcoes.png`

Exemplo:

```md
![Login](docs/images/login.png)
![Dashboard](docs/images/dashboard.png)
![Transacoes](docs/images/transacoes.png)
![Orcamentos](docs/images/orcamentos.png)
![Metas](docs/images/metas.png)
![Mais Opcoes](docs/images/mais-opcoes.png)
```

### Preview sugerido

```md
| Dashboard | Nova Transacao | Metas |
|-----------|----------------|-------|
| ![Dashboard](docs/images/dashboard.png) | ![Nova Transacao](docs/images/nova-transacao.png) | ![Metas](docs/images/metas.png) |

| Transacoes | Mais Opcoes | Orcamentos |
|-----------|-------------|------------|
| ![Transacoes](docs/images/transacoes.png) | ![Mais Opcoes](docs/images/mais-opcoes.png) | ![Orcamentos](docs/images/orcamentos.png) |
```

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
- `PORT` opcional, padrao `3333`

Depois execute:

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

No Android emulador, `10.0.2.2` pode ser usado para acessar a maquina local.

## Credenciais Demo

Use a conta criada no seed do banco:

- E-mail: `teste@gmail.com`
- Senha: `123456`

## Estrutura do Projeto

```text
.
|-- api/                 # Backend, Prisma, seed e migrations
|-- mobile/              # App Flutter
|-- docs/                # Documentacao e imagens
`-- README.md
```

## Licenca de Uso

Este projeto foi criado para fins de estudo, demonstracao e portfolio. Ele pode ser comercializado desde que sejam feitas as adequacoes necessarias de licenca, marca, infraestrutura e distribuicao.

## Observacoes

- O arquivo `.env` real nao deve ser versionado.
- A URL da API deve ser ajustada via `API_BASE_URL` quando necessario.
- As telas demo foram mantidas de forma visual por design.
