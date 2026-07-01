# Clareza Financeira

## Descrição Curta

Clareza Financeira é um aplicativo móvel para gestão de finanças pessoais, desenvolvido como um projeto de portfólio para demonstrar habilidades em desenvolvimento full-stack com Flutter e Node.js.

**Nota Importante:** Este é um projeto de portfólio e não se destina à comercialização. Funcionalidades avançadas como integração bancária, upload de faturas, pagamentos e notificações push são apenas demonstrações visuais (mockups) e não possuem implementação funcional completa.

---

## Tabela de Conteúdos

- [Visão Geral do Projeto](#visão-geral-do-projeto)
- [Arquitetura](#arquitetura)
- [Tecnologias Utilizadas](#tecnologias-utilizadas)
- [Funcionalidades](#funcionalidades)
- [Demonstração Visual](#demonstração-visual)
- [Como Executar o Projeto](#como-executar-o-projeto)
- [Status do Projeto](#status-do-projeto)
- [Próximos Passos](#próximos-passos)

---

## Visão Geral do Projeto

### O Problema

Muitas pessoas enfrentam dificuldades para gerenciar suas finanças pessoais de forma eficaz. A falta de uma ferramenta simples e intuitiva para rastrear despesas e receitas leva ao excesso de gastos e à dificuldade em alcançar metas financeiras.

### A Solução

O Clareza Financeira oferece uma interface móvel amigável para:
-   Registrar e categorizar transações (despesas e receitas).
-   Criar e acompanhar orçamentos mensais.
-   Definir e visualizar o progresso de metas financeiras.
-   Obter insights sobre os hábitos de consumo através de um dashboard dinâmico.

O objetivo principal é fornecer uma solução completa que não apenas resolva um problema real, mas também demonstre a capacidade técnica de construir uma aplicação robusta, escalável e bem-estruturada.

---

## Arquitetura

O projeto segue uma arquitetura cliente-servidor moderna:

-   **Backend (API):** Uma API RESTful desenvolvida com **Node.js**, **Express** e **TypeScript**. É responsável por toda a lógica de negócios, autenticação de usuários e persistência de dados.
-   **Frontend (Mobile App):** Um aplicativo multiplataforma construído com **Flutter**, garantindo uma experiência de usuário consistente em dispositivos Android e iOS a partir de uma única base de código.
-   **Banco de Dados:** Um banco de dados **PostgreSQL** hospedado na nuvem (serverless) pela **Neon**. O acesso aos dados é gerenciado pelo ORM **Prisma**, que garante segurança e eficiência.

![Arquitetura](docs/images/architecture.png)  <!-- Placeholder for architecture diagram -->

---

## Tecnologias Utilizadas

-   **Backend:**
    -   Node.js com TypeScript
    -   Framework Express.js
    -   Prisma (ORM para interação com o banco de dados)
    -   PostgreSQL (Hospedado na Neon)
    -   JSON Web Tokens (JWT) para autenticação e autorização
    -   Zod para validação de schemas

-   **Frontend (Mobile App):**
    -   Flutter e Dart
    -   Gerenciamento de estado (ex: Provider, BLoC)
    -   Consumo de API REST

-   **Ferramentas e DevOps:**
    -   Git e GitHub para controle de versão
    -   VS Code como ambiente de desenvolvimento

---

## Funcionalidades

### Funcionalidades Reais (Implementadas)

-   **Autenticação de Usuário:** Cadastro e login seguros.
-   **Gestão de Transações:** Criação, leitura, atualização e exclusão (CRUD) de despesas e receitas.
-   **Categorização:** Classificação de transações em categorias personalizáveis.
-   **Gestão de Orçamentos:** Definição de limites de gastos mensais por categoria.
-   **Gestão de Metas:** Criação e acompanhamento de metas financeiras (ex: "Viagem de Férias").
-   **Dashboard:** Visualização rápida do balanço financeiro, últimas transações e progresso de metas.

### Funcionalidades Visuais (Demonstrativas)

Para enriquecer o portfólio e demonstrar habilidades de design de produto e UI/UX, algumas telas foram criadas como conceitos visuais, sem implementação completa no backend:

-   **Integração Bancária:** Tela para simular a conexão com contas bancárias.
-   **Upload de Faturas:** Interface para upload de faturas de cartão de crédito.
-   **Notificações Push:** Design de alertas sobre orçamentos e metas.
-   **Pagamentos:** Fluxo de tela para simular pagamentos dentro do app.

---

## Demonstração Visual

### Telas do Aplicativo

*(Aqui estarão os prints do aplicativo quando finalizados)*

| Dashboard | Transações |
| :---: | :---: |
| ![Screenshot Dashboard](docs/images/dashboard.png) | ![Screenshot Transactions](docs/images/transactions.png) |

| Orçamentos | Metas |
| :---: | :---: |
| ![Screenshot Budgets](docs/images/budgets.png) | ![Screenshot Goals](docs/images/goals.png) |

### GIF de Demonstração

*(Um GIF mostrando o fluxo de uso principal do app será adicionado aqui)*

![Demo GIF](docs/images/demo.gif)

---

## Como Executar o Projeto

Siga os passos abaixo para configurar e rodar o ambiente de desenvolvimento localmente.

### Pré-requisitos

-   [Node.js](https://nodejs.org/) (versão 18 ou superior)
-   [Flutter SDK](https://flutter.dev/docs/get-started/install) (versão 3.x)
-   Uma conta gratuita na [Neon](https://neon.tech/) para o banco de dados PostgreSQL.

### 1. Configurando o Backend (API)

```bash
# 1. Clone o repositório
git clone https://github.com/seu-usuario/clareza-financeira.git
cd clareza-financeira/api

# 2. Instale as dependências
npm install

# 3. Configure as variáveis de ambiente
# Crie um arquivo .env na pasta 'api' a partir do exemplo
cp .env.example .env
```

Abra o arquivo `.env` e preencha as variáveis:
-   `DATABASE_URL`: String de conexão do seu banco de dados PostgreSQL na Neon.
-   `JWT_SECRET`: Uma chave secreta para gerar os tokens de autenticação (ex: `my-super-secret-key-123`).

```bash
# 4. Aplique as migrações do banco de dados
npx prisma migrate dev

# 5. (Opcional) Popule o banco com dados iniciais
npx prisma db seed

# 6. Inicie o servidor de desenvolvimento
npm run dev

# O servidor estará rodando em http://localhost:3000
```

### 2. Configurando o Frontend (App Flutter)

```bash
# 1. Navegue para a pasta do aplicativo
cd ../mobile

# 2. Instale as dependências do Flutter
flutter pub get

# 3. Garanta que o backend esteja rodando

# 4. Execute o aplicativo em um emulador ou dispositivo físico
flutter run
```

---

## Status do Projeto

**Em Desenvolvimento.**

O projeto está em fase ativa de desenvolvimento, com as funcionalidades principais sendo implementadas e refinadas.

---

## Próximos Passos

-   [ ] Implementar testes unitários e de integração para o backend.
-   [ ] Adicionar testes de widget e de integração para o app Flutter.
-   [ ] Refinar a interface do usuário (UI) e a experiência do usuário (UX).
-   [ ] Construir um pipeline de CI/CD para automação de testes e builds.
-   [ ] Adicionar mais insights e gráficos no dashboard.
