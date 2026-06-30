# Documentação da API - Clareza Financeira

Este documento descreve os endpoints da API do projeto Clareza Financeira.

URL Base: `/api`

---
## Autenticação
... (conteúdo existente) ...

---
## Categorias
... (conteúdo existente) ...

---
## Transações
... (conteúdo existente) ...

---
## Dashboard
... (conteúdo existente) ...

---
## Metas Financeiras
... (conteúdo existente) ...

---
## Orçamentos (Budgets)

Endpoints para gerenciar os orçamentos mensais do usuário. **Requer autenticação.**

### `POST /budgets`

Cria um novo orçamento para um mês/ano. Pode ser geral ou por categoria.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Body (raw JSON)

```json
{
  "year": 2026,
  "month": 7,
  "limitAmount": 1000,
  "categoryId": "ID_DA_CATEGORIA_DE_ALIMENTACAO"
}
```

#### Resposta de Sucesso (201 Created)
Retorna o orçamento recém-criado com os detalhes de gastos atuais.
```json
{
    "success": true,
    "data": {
        "id": "clx9opqrs000108l4d4f4e4e4",
        "month": 7,
        "year": 2026,
        "limitAmount": 1000,
        "userId": "clx6yqg7c000008l4h2g1g1h1",
        "categoryId": "ID_DA_CATEGORIA_DE_ALIMENTACAO",
        "createdAt": "2026-07-01T11:00:00.000Z",
        "updatedAt": "2026-07-01T11:00:00.000Z",
        "spentAmount": 0,
        "remainingAmount": 1000,
        "usedPercentage": 0,
        "category": {
            "id": "ID_DA_CATEGORIA_DE_ALIMENTACAO",
            "name": "Alimentação",
            "icon": "food",
            "color": "#ef4444"
        }
    }
}
```
#### Respostas de Erro
* `409 Conflict`: Se já existir um orçamento para a mesma categoria (ou um geral) no mesmo mês/ano.

### `GET /budgets`

Lista os orçamentos do usuário para um mês/ano específico.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Query Parameters (obrigatórios)
*   `month` (número, 1-12)
*   `year` (número, ex: 2026)

#### Exemplo de Requisição
`GET /api/budgets?year=2026&month=7`

#### Resposta de Sucesso (200 OK)
Retorna uma lista de orçamentos, cada um com seus detalhes de gastos.
```json
{
    "success": true,
    "data": [
        {
            "id": "clx9opqrs000108l4d4f4e4e4",
            "month": 7,
            "year": 2026,
            "limitAmount": 1000,
            // ...
            "spentAmount": 250.50,
            "remainingAmount": 749.50,
            "usedPercentage": 25.05,
            "category": {
                "id": "ID_DA_CATEGORIA_DE_ALIMENTACAO",
                "name": "Alimentação",
                "icon": "food",
                "color": "#ef4444"
            }
        }
    ]
}
```

### `GET /budgets/:id`

Busca um orçamento específico pelo ID.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx9opqrs000108l4d4f4e4e4",
        // ... todos os campos, incluindo os calculados
    }
}
```

### `PUT /budgets/:id`

Atualiza o valor limite (`limitAmount`) de um orçamento.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Body (raw JSON)
```json
{
  "limitAmount": 1200
}
```

#### Resposta de Sucesso (200 OK)
Retorna o objeto do orçamento atualizado com os novos cálculos.
```json
{
    "success": true,
    "data": {
        "id": "clx9opqrs000108l4d4f4e4e4",
        "limitAmount": 1200,
        // ...
        "remainingAmount": 949.50,
        "usedPercentage": 20.87
    }
}
```

### `DELETE /budgets/:id`

Deleta um orçamento.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "id": "clx9opqrs000108l4d4f4e4e4"
    }
}
```
