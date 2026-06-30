# Documentação da API - Clareza Financeira

Este documento descreve os endpoints da API do projeto Clareza Financeira.

URL Base: `/api`

---

## Autenticação
... (conteúdo existente de autenticação) ...

---
## Categorias
... (conteúdo existente de categorias) ...

---
## Transações
... (conteúdo existente de transações) ...

---
## Dashboard
... (conteúdo existente do dashboard) ...

---
## Metas Financeiras

Endpoints para gerenciar as metas financeiras do usuário. **Requer autenticação.**

### `POST /goals`

Cria uma nova meta financeira.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Body (raw JSON)

```json
{
  "title": "Viagem para a Europa",
  "targetAmount": 25000,
  "currentAmount": 1500,
  "deadline": "2027-12-31T23:59:59.000Z"
}
```

#### Resposta de Sucesso (201 Created)
```json
{
    "success": true,
    "data": {
        "id": "clx8jklmn000108l4d4f4e4e4",
        "title": "Viagem para a Europa",
        "targetAmount": 25000,
        "currentAmount": 1500,
        "deadline": "2027-12-31T23:59:59.000Z",
        "createdAt": "2026-07-01T10:00:00.000Z",
        "updatedAt": "2026-07-01T10:00:00.000Z",
        "userId": "clx6yqg7c000008l4h2g1g1h1",
        "progressPercentage": 6 
    }
}
```

### `GET /goals`

Lista todas as metas financeiras do usuário autenticado.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)

```json
{
    "success": true,
    "data": [
        {
            "id": "clx8jklmn000108l4d4f4e4e4",
            "title": "Viagem para a Europa",
            "targetAmount": 25000,
            "currentAmount": 1500,
            "deadline": "2027-12-31T23:59:59.000Z",
            "createdAt": "2026-07-01T10:00:00.000Z",
            "updatedAt": "2026-07-01T10:00:00.000Z",
            "userId": "clx6yqg7c000008l4h2g1g1h1",
            "progressPercentage": 6
        }
    ]
}
```

### `GET /goals/:id`

Busca uma meta financeira específica pelo ID.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx8jklmn000108l4d4f4e4e4",
        "title": "Viagem para a Europa",
        "targetAmount": 25000,
        "currentAmount": 1500,
        // ...
        "progressPercentage": 6
    }
}
```

### `PUT /goals/:id`

Atualiza uma meta financeira. Frequentemente usado para atualizar o `currentAmount`.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Body (raw JSON)
*Apenas os campos a serem atualizados são necessários.*
```json
{
  "currentAmount": 2000
}
```

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx8jklmn000108l4d4f4e4e4",
        "title": "Viagem para a Europa",
        "targetAmount": 25000,
        "currentAmount": 2000,
        // ...
        "progressPercentage": 8
    }
}
```

### `DELETE /goals/:id`

Deleta uma meta financeira.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx8jklmn000108l4d4f4e4e4"
    }
}
```
