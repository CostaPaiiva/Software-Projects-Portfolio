# Arquitetura do Projeto Clareza Financeira

Este documento descreve a arquitetura de alto nível do projeto.

## Visão Geral

O projeto segue uma arquitetura cliente-servidor desacoplada, organizada em um monorepo.

`Flutter App -> API (Node.js) -> Prisma ORM -> Neon PostgreSQL`

## Componentes

-   **/mobile**: O aplicativo móvel desenvolvido em Flutter, responsável pela interface do usuário.
-   **/api**: A API backend construída com Node.js, Express e TypeScript. Ela centraliza todas as regras de negócio e é a única camada com acesso ao banco de dados.
-   **/docs**: Contém a documentação do projeto, como este arquivo e o roadmap.

**Regra de Ouro**: O aplicativo Flutter (`/mobile`) **NUNCA** se conectará diretamente ao banco de dados. A string de conexão do banco de dados reside apenas no backend, como uma variável de ambiente, garantindo a segurança dos dados. A connection string do Neon é carregada a partir do arquivo `.env` na API e não é exposta de nenhuma forma ao lado do cliente.