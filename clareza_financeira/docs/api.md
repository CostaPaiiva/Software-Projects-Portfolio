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

Endpoints com dados agregados para a visualização do dashboard. **Requer autenticação.**

### `GET /dashboard/summary`

Retorna um resumo completo dos dados financeiros do usuário para um determinado período.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Query Parameters (opcionais)
*   `month` (número, 1-12): Filtra os dados para um mês específico. Requer `year`. Se omitido, usa o mês atual.
*   `year` (número, ex: 2026): Filtra os dados para um ano específico. Se omitido, usa o ano atual.

#### Exemplo de Requisição
`GET /api/dashboard/summary?year=2026&month=7`

#### Resposta de Sucesso (200 OK)
```json
{
    "success": true,
    "data": {
        "totalIncome": 8500.75,
        "totalExpense": 4250.50,
        "balance": 4250.25,
        "expensesByCategory": [
            {
                "category": {
                    "id": "clx7id...",
                    "name": "Moradia",
                    "icon": "home",
                    "color": "#8b5cf6"
                },
                "total": 1950.70,
                "percentage": 45.89
            },
            {
                "category": {
                    "id": "clx7ie...",
                    "name": "Alimentação",
                    "icon": "food",
                    "color": "#ef4444"
                },
                "total": 980.30,
                "percentage": 23.06
            }
        ],
        "incomeByCategory": [
            {
                "category": {
                    "id": "clx7if...",
                    "name": "Salário",
                    "icon": "salary",
                    "color": "#16a34a"
                },
                "total": 7500,
                "percentage": 88.23
            },
            {
                "category": {
                    "id": "clx7ig...",
                    "name": "Freelance",
                    "icon": "freelance",
                    "color": "#0ea5e9"
                },
                "total": 1000.75,
                "percentage": 11.77
            }
        ],
        "monthlyEvolution": [
            {
                "month": "Feb",
                "year": 2026,
                "income": 7000,
                "expense": 3800,
                "balance": 3200
            },
            {
                "month": "Mar",
                "year": 2026,
                "income": 7200,
                "expense": 4100,
                "balance": 3100
            },
            // ... (outros 4 meses)
            {
                "month": "Jul",
                "year": 2026,
                "income": 8500.75,
                "expense": 4250.50,
                "balance": 4250.25
            }
        ],
        "recentTransactions": [
            {
                "id": "clx7ih...",
                "title": "Supermercado",
                "amount": 150.45,
                "type": "EXPENSE",
                "transactionDate": "2026-07-28T18:00:00.000Z",
                "category": {
                    "name": "Alimentação",
                    "icon": "food",
                    "color": "#ef4444"
                }
            }
            // ... (outras 4 transações)
        ]
    }
}
```
