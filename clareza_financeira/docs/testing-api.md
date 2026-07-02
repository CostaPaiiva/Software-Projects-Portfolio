# Testes da API

Guia rapido para validar a API localmente.

## Pre-requisitos

- PostgreSQL configurado.
- Arquivo `api/.env` criado.
- Migrations aplicadas.
- Seed executado.

## Subir a API

```bash
cd api
npm run dev
```

## Fluxo recomendado de teste

1. `GET /health`
2. `POST /auth/register`
3. `POST /auth/login`
4. `GET /auth/me`
5. `GET /categories`
6. `POST /categories`
7. `GET /transactions`
8. `POST /transactions`
9. `GET /dashboard/summary`
10. `GET /goals`
11. `GET /budgets`
12. `GET /insights`

## Ferramenta recomendada

Use os arquivos `.http` em `api/http/` com a extensao REST Client no VS Code.

## Dica de autenticacao

Salve o token retornado no login e reutilize nos endpoints protegidos com:

```text
Authorization: Bearer <token>
```
