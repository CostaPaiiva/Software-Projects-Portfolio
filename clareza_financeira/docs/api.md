# API - Clareza Financeira

Base URL local:

```text
http://localhost:3333/api
```

## Health check

`GET /health`

Resposta esperada:

```json
{
  "status": "ok",
  "app": "Clareza Financeira API"
}
```

## Autenticacao

### `POST /auth/register`

Cria um novo usuario.

### `POST /auth/login`

Realiza login e retorna token JWT.

### `GET /auth/me`

Retorna os dados do usuario autenticado.

Header:

```text
Authorization: Bearer <token>
```

## Categorias

Rotas protegidas:

- `GET /categories`
- `POST /categories`
- `GET /categories/:id`
- `PUT /categories/:id`
- `DELETE /categories/:id`

## Transacoes

Rotas protegidas:

- `GET /transactions`
- `POST /transactions`
- `GET /transactions/:id`
- `PUT /transactions/:id`
- `DELETE /transactions/:id`

Campos esperados no cadastro:

- `title`
- `amount`
- `type`
- `transactionDate`
- `description` opcional
- `categoryId` opcional

## Dashboard

`GET /dashboard/summary`

Retorna os resumos exibidos no painel principal do app.

## Metas

Rotas protegidas:

- `GET /goals`
- `POST /goals`
- `GET /goals/:id`
- `PUT /goals/:id`
- `DELETE /goals/:id`

Campos principais:

- `title`
- `targetAmount`
- `currentAmount`
- `deadline` opcional

## Orcamentos

Rotas protegidas:

- `GET /budgets`
- `POST /budgets`
- `GET /budgets/:id`
- `PUT /budgets/:id`
- `DELETE /budgets/:id`

Campos principais:

- `month`
- `year`
- `limitAmount`
- `categoryId` opcional

## Insights

`GET /insights`

Retorna alertas e destaques financeiros com base nos dados do usuario.

## Observacoes

- Todas as rotas, exceto `health` e `auth`, exigem autenticacao.
- A API usa o prefixo `/api` definido no Express.
- O app Flutter deve apontar para a URL da API atraves de `API_BASE_URL`.
