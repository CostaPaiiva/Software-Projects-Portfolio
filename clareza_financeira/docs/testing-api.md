# Guia de Testes da API

Este documento fornece um guia prático para configurar o ambiente e testar todos os endpoints da API do Clareza Financeira localmente.

## 1. Pré-requisitos

Antes de começar, certifique-se de que você já configurou o banco de dados conforme descrito no arquivo [`database.md`](./database.md).

Resumo rápido:
1.  Tenha o PostgreSQL rodando.
2.  Crie um arquivo `.env` na pasta `api/` com a `DATABASE_URL` correta.
3.  Rode as migrações: `npm run prisma:migrate`.
4.  Popule o banco com dados de teste: `npm run db:seed`.

## 2. Iniciando o Servidor

Para iniciar o servidor da API em modo de desenvolvimento, navegue até a pasta `api/` e execute:

```bash
npm run dev
```
O servidor estará rodando em `http://localhost:3000`.

## 3. Ferramenta de Teste Recomendada

Recomendamos o uso da extensão [**REST Client**](https://marketplace.visualstudio.com/items?itemName=humao.rest-client) para o VS Code.

Para facilitar, criamos uma coleção de arquivos `.http` na pasta `api/http/`. Esses arquivos permitem que você teste todos os endpoints de forma interativa com apenas um clique.

**Como usar:**
1.  Abra um dos arquivos `.http` no VS Code (ex: `api/http/auth.http`).
2.  Você verá um link "Send Request" acima de cada requisição. Clique nele para enviar a requisição.
3.  A resposta da API aparecerá em uma aba ao lado.
4.  Variáveis como `{{token}}` são salvas automaticamente após o login e reutilizadas nas requisições seguintes.

## 4. Ordem de Teste Lógica

Siga esta ordem para um fluxo de teste coerente:

1.  **/health**: Verifique se a API está no ar e respondendo.
2.  **/auth/register**: Crie um novo usuário.
3.  **/auth/login**: Faça login com o usuário criado para obter um token de autenticação. O REST Client salvará este token automaticamente.
4.  **/auth/me**: Use o token para buscar os dados do usuário autenticado e verificar se a autenticação está funcionando.
5.  **/categories**: Gerencie (crie, liste, edite, delete) as categorias do usuário.
6.  **/transactions**: Gerencie as transações, associando-as às categorias criadas. Teste os filtros de data e tipo.
7.  **/dashboard/summary**: Com transações já criadas, verifique se os dados agregados (totais, balanço) estão corretos.
8.  **/goals**: Gerencie as metas financeiras do usuário.
9.  **/budgets**: Gerencie os orçamentos mensais, que são calculados com base nas transações.
10. **/insights**: Por fim, verifique os insights gerados com base em todos os dados criados.

Este fluxo garante que você tenha os dados necessários (como usuário, token e categorias) antes de testar os endpoints que dependem deles.
