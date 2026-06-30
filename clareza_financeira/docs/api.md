# Documentação da API - Clareza Financeira

Este documento descreve os endpoints da API do projeto Clareza Financeira.

URL Base: `/api`

-----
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
... (conteúdo existente) ...

---
## Insights Financeiros

Endpoint que gera uma lista de insights e alertas com base nos dados do usuário. **Requer autenticação.**

### `GET /insights`

Retorna uma lista de insights para um determinado período.

#### Headers
*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Query Parameters (opcionais)
*   `month` (número, 1-12): Filtra a análise para um mês específico. Requer `year`. Se omitido, usa o mês atual.
*   `year` (número, ex: 2026): Filtra a análise para um ano específico. Se omitido, usa o ano atual.

#### Exemplo de Requisição
`GET /api/insights?year=2026&month=7`

#### Resposta de Sucesso (200 OK)
Retorna uma lista de objetos de insight. A lista pode estar vazia se nenhum insight for gerado.
```json
{
    "success": true,
    "data": [
        {
            "type": "info",
            "title": "Principal Gasto do Mês",
            "message": "Sua maior categoria de despesa este mês foi "Moradia", com um total de R$ 1950.70."
        },
        {
            "type": "warning",
            "title": "Aumento nas Despesas",
            "message": "Atenção! Suas despesas aumentaram 15% em comparação com o mês anterior."
        },
        {
            "type": "warning",
            "title": "Despesas Elevadas",
            "message": "Cuidado! Suas despesas representam 85% do total de suas receitas este mês."
        },
        {
            "type": "success",
            "title": "Redução de Despesas",
            "message": "Parabéns! Você reduziu suas despesas em 20% este mês."
        },
        {
            "type": "warning",
            "title": "Orçamento Excedido",
            "message": "Você ultrapassou o orçamento para a categoria "Lazer". Gasto: R$ 550.00 de R$ 400.00."
        },
        {
            "type": "success",
            "title": "Excelente Evolução",
            "message": "Parabéns! Seu melhor mês nos últimos 6 meses foi Jul, com uma melhoria de saldo de R$ 1150.25 em relação ao mês anterior."
        }
    ]
}
```
