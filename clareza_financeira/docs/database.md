# Documentação do Banco de Dados

Este documento descreve como configurar e gerenciar o banco de dados do projeto Clareza Financeira.

## Tecnologia

Utilizamos **PostgreSQL** como nosso banco de dados e **Prisma** como nosso ORM (Object-Relational Mapper) para facilitar a interação com o banco, gerenciar o schema e executar migrações.

## 1. Configuração do Ambiente

O Prisma se conecta ao banco de dados através da variável de ambiente `DATABASE_URL`.

1.  **Crie um arquivo `.env`** na raiz da pasta `api/`.
2.  Copie o conteúdo do arquivo `api/.env.example` para o seu novo `.env`.
3.  **Atualize a `DATABASE_URL`** com a string de conexão do seu banco de dados PostgreSQL.

**Exemplo de `.env`:**
```dotenv
# String de conexão para um banco PostgreSQL rodando localmente via Docker
DATABASE_URL="postgresql://docker:docker@localhost:5432/clareza_financeira?schema=public"

# Chave secreta para os tokens JWT
JWT_SECRET="your-super-secret-jwt-key"
```

## 2. Migrações (Migrations)

As migrações são como um controle de versão para o seu banco de dados. Elas garantem que o schema do seu banco corresponda ao que está definido em `api/prisma/schema.prisma`.

Para aplicar todas as migrações pendentes e criar as tabelas do banco de dados, execute o seguinte comando dentro da pasta `api/`:

```bash
npm run prisma:migrate
```
ou
```bash
npx prisma migrate dev
```
Este comando irá ler a pasta `api/prisma/migrations` e aplicar as alterações necessárias no seu banco.

## 3. Popular o Banco (Seed)

Para facilitar os testes e o desenvolvimento, criamos um script que popula o banco com dados de exemplo (usuário demo, categorias, transações, etc.).

Para executar o script de seed, rode o comando dentro da pasta `api/`:
```bash
npm run db:seed
```
Isso irá apagar os dados existentes e inserir um conjunto novo de dados de teste.

**Credenciais do usuário de teste:**
*   **Email**: `demo@example.com`
*   **Senha**: `123456`

## 4. Visualizar o Banco (Prisma Studio)

O Prisma Studio é uma ferramenta visual que permite ver e editar os dados do seu banco de dados diretamente no navegador. É extremamente útil para depuração.

Para iniciar o Prisma Studio, execute o comando na pasta `api/`:
```bash
npm run prisma:studio
```
Ele abrirá automaticamente em `http://localhost:5555`.
