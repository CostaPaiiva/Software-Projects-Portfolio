# Documentação da API - Clareza Financeira

Este documento descreve os endpoints da API do projeto Clareza Financeira.

URL Base: `/api`

---

## Autenticação

### `POST /auth/register`

Registra um novo usuário no sistema.

#### Body (raw JSON)

```json
{
  "name": "Nome do Usuário",
  "email": "usuario@example.com",
  "password": "senha_com_pelo_menos_6_caracteres"
}
```

#### Resposta de Sucesso (201 Created)

```json
{
    "success": true,
    "data": {
        "id": "clx6yqg7c000008l4h2g1g1h1",
        "name": "Nome do Usuário",
        "email": "usuario@example.com",
        "createdAt": "2026-06-30T21:00:00.000Z",
        "updatedAt": "2026-06-30T21:00:00.000Z"
    }
}
```

### `POST /auth/login`

Autentica um usuário e retorna um token JWT.

#### Body (raw JSON)

```json
{
  "email": "usuario@example.com",
  "password": "senha_do_usuario"
}
```

#### Resposta de Sucesso (200 OK)

```json
{
    "success": true,
    "data": {
        "user": {
            "id": "clx6yqg7c000008l4h2g1g1h1",
            "name": "Nome do Usuário",
            "email": "usuario@example.com",
            "createdAt": "2026-06-30T21:00:00.000Z",
            "updatedAt": "2026-06-30T21:00:00.000Z"
        },
        "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
    }
}
```

### `GET /auth/me`

Retorna os dados do usuário autenticado. Rota protegida.

#### Headers

*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)

```json
{
    "success": true,
    "data": {
        "id": "clx6yqg7c000008l4h2g1g1h1",
        "name": "Nome do Usuário",
        "email": "usuario@example.com",
        "createdAt": "2026-06-30T21:00:00.000Z",
        "updatedAt": "2026-06-30T21:00:00.000Z"
    }
}
```

---
## Categorias

Endpoints para gerenciar as categorias do usuário. **Requer autenticação.**

### `POST /categories`

Cria uma nova categoria.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Body (raw JSON)

```json
{
  "name": "Salário",
  "type": "INCOME",
  "icon": "salary-icon",
  "color": "#16a34a"
}
```

#### Resposta de Sucesso (201 Created)
```json
{
    "success": true,
    "data": {
        "id": "clx6z2abc000108l4d4f4e4e4",
        "name": "Salário",
        "type": "INCOME",
        "icon": "salary-icon",
        "color": "#16a34a",
        "userId": "clx6yqg7c000008l4h2g1g1h1",
        "createdAt": "2026-06-30T21:05:00.000Z",
        "updatedAt": "2026-06-30T21:05:00.000Z"
    }
}
```

### `GET /categories`

Lista todas as categorias do usuário autenticado.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)

```json
{
    "success": true,
    "data": [
        {
            "id": "clx6z2abc000108l4d4f4e4e4",
            "name": "Salário",
            "type": "INCOME",
            "icon": "salary-icon",
            "color": "#16a34a",
            "userId": "clx6yqg7c000008l4h2g1g1h1",
            "createdAt": "2026-06-30T21:05:00.000Z",
            "updatedAt": "2026-06-30T21:05:00.000Z"
        },
        {
            "id": "clx6z3def000208l4f5g5h5h5",
            "name": "Alimentação",
            "type": "EXPENSE",
            "icon": "food-icon",
            "color": "#ef4444",
            "userId": "clx6yqg7c000008l4h2g1g1h1",
            "createdAt": "2026-06-30T21:06:00.000Z",
            "updatedAt": "2026-06-30T21:06:00.000Z"
        }
    ]
}
```

### `GET /categories/:id`

Busca uma categoria específica pelo ID.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)

```json
{
    "success": true,
    "data": {
        "id": "clx6z2abc000108l4d4f4e4e4",
        "name": "Salário",
        "type": "INCOME",
        "icon": "salary-icon",
        "color": "#16a34a",
        "userId": "clx6yqg7c000008l4h2g1g1h1",
        "createdAt": "2026-06-30T21:05:00.000Z",
        "updatedAt": "2026-06-30T21:05:00.000Z"
    }
}
```
#### Respostas de Erro
* `404 Not Found`: Se a categoria não for encontrada.
* `403 Forbidden`: Se a categoria pertencer a outro usuário.

### `PUT /categories/:id`

Atualiza uma categoria específica.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Body (raw JSON)
*Apenas os campos a serem atualizados são necessários.*
```json
{
  "name": "Salário Mensal",
  "color": "#10b981"
}
```

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx6z2abc000108l4d4f4e4e4",
        "name": "Salário Mensal",
        "type": "INCOME",
        "icon": "salary-icon",
        "color": "#10b981",
        "userId": "clx6yqg7c000008l4h2g1g1h1",
        "createdAt": "2026-06-30T21:05:00.000Z",
        "updatedAt": "2026-06-30T21:10:00.000Z"
    }
}
```

### `DELETE /categories/:id`

Deleta uma categoria específica.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx6z2abc000108l4d4f4e4e4"
    }
}
```
#### Respostas de Erro
* `409 Conflict`: Se a categoria estiver associada a transações ou orçamentos existentes.
