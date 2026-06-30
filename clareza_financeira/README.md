# Clareza Financeira
Sistema de controle financeiro pessoal em construção.

Este é o repositório oficial do projeto de portfólio "Clareza Financeira".

## Visão do Projeto

O Clareza Financeira é um aplicativo de finanças pessoais projetado para ajudar os usuários a obterem clareza sobre sua vida financeira. Ele oferece ferramentas para rastreamento de despesas, criação de orçamentos, definição de metas e visualização de insights.

## Arquitetura

O projeto é construído em uma arquitetura monorepo com as seguintes partes:

-   **/mobile**: O aplicativo móvel desenvolvido em Flutter.
-   **/api**: A API backend construída com Node.js, Express, TypeScript, Prisma e Neon PostgreSQL.
-   **/docs**: A documentação do projeto.

**Regra de Ouro**: O aplicativo Flutter (`/mobile`) **NUNCA** se conectará diretamente ao banco de dados. Toda a comunicação deve passar pela API (`/api`).

## Stack Tecnológico

-   **App Mobile**: Flutter
-   **Backend**: Node.js, Express, TypeScript
-   **Banco de Dados**: Neon PostgreSQL (plano Free)
-   **ORM**: Prisma
-   **Autenticação**: JWT (JSON Web Token) + bcrypt

## Funcionalidades

### Funcionalidades Reais

As seguintes funcionalidades serão completamente implementadas:

-   Login e Cadastro de usuários.
-   CRUD (Criar, Ler, Atualizar, Deletar) de Categorias de despesas/receitas.
-   CRUD de Receitas e Despesas.
-   Dashboard financeiro com resumos e gráficos.
-   Definição e acompanhamento de Metas Financeiras.
-   Criação de Orçamentos Mensais.
-   Geração de Insights simples baseados nos dados do usuário.

### Funcionalidades Visuais (Demonstrativas)

As funcionalidades abaixo terão telas e componentes visuais, mas suas ações estarão desabilitadas ou exibirão uma mensagem de "Funcionalidade em breve", pois o foco é demonstrar a capacidade de construção de UI/UX.

-   Pagamentos e assinaturas.
-   Upload de comprovantes.
-   Integração bancária (Open Finance).
-   Notificações push.
