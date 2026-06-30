# Documentação da API - Clareza Financeira

Este documento descreve os endpoints da API do projeto Clareza Financeira.

URL Base: `/`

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

Retorna o objeto do usuário recém-criado, sem o hash da senha.

```json
{
  "id": "clx5wrbv7000008l4g1g1h1h1",
  "name": "Nome do Usuário",
  "email": "usuario@example.com",
  "createdAt": "2026-06-30T19:48:42.235Z",
  "updatedAt": "2026-06-30T19:48:42.235Z"
}
```

#### Respostas de Erro

*   **400 Bad Request**: Se os dados forem inválidos (e.g., email já existe, senha curta).
    ```json
    {
      "message": "User with this email already exists"
    }
    ```

---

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

Retorna o objeto do usuário e o token de acesso.

```json
{
  "user": {
    "id": "clx5wrbv7000008l4g1g1h1h1",
    "name": "Nome do Usuário",
    "email": "usuario@example.com",
    "createdAt": "2026-06-30T19:48:42.235Z",
    "updatedAt": "2026-06-30T19:48:42.235Z"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

#### Respostas de Erro

*   **401 Unauthorized**: Se as credenciais forem inválidas.
    ```json
    {
      "message": "Invalid email or password"
    }
    ```

---

### `GET /auth/me`

Retorna os dados do usuário autenticado. Rota protegida.

#### Headers

*   `Authorization`: `Bearer SEU_TOKEN_JWT`

#### Resposta de Sucesso (200 OK)

Retorna o objeto do usuário autenticado.

```json
{
  "id": "clx5wrbv7000008l4g1g1h1h1",
  "name": "Nome do Usuário",
  "email": "usuario@example.com",
  "createdAt": "2026-06-30T19:48:42.235Z",
  "updatedAt": "2026-06-30T19:48:42.235Z"
}
```

#### Respostas de Erro

*   **401 Unauthorized**: Se o token não for fornecido, for inválido ou expirado.
    ```json
    {
      "message": "Unauthorized: Token not provided"
    }
    ```
    ```json
    {
      "message": "Unauthorized: Invalid token"
    }
    ```
