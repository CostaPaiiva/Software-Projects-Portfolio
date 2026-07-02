# Deploy no Render

Guia simples para publicar a API no Render.

## Passos

1. Envie o codigo para um repositório Git.
2. Crie um `Web Service` no Render.
3. Aponte o root directory para `api`.
4. Configure as variaveis de ambiente.

## Build command

```bash
npm install && npm run prisma:generate && npm run build
```

## Start command

```bash
npm start
```

## Variaveis de ambiente

- `DATABASE_URL`
- `JWT_SECRET`
- `NODE_ENV=production`

## Banco

Se o banco estiver vazio, rode:

```bash
cd api
npm run prisma:deploy
npm run db:seed
```

## Flutter apontando para o deploy

```bash
flutter run --dart-define=API_BASE_URL=https://SEU-SERVICO.onrender.com
```

O app adiciona o prefixo `/api` internamente.
