# Deploy no Render

Este guia prepara o backend do Clareza Financeira para deploy gratuito no Render e explica como apontar o app Flutter para a URL online.

## 1. Suba o codigo no GitHub

1. Faça commit das mudancas locais.
2. Envie o repositorio para um GitHub publico ou privado.
3. Garanta que o `.env` real nao foi versionado.

## 2. Crie o Web Service no Render

1. Acesse o painel do Render e clique em `New +`.
2. Escolha `Web Service`.
3. Conecte o repositorio do GitHub.
4. Se o Render pedir o diretorio do projeto, selecione `api`.

O Render documenta o fluxo de Web Services, build command, start command, variaveis de ambiente e health check na documentacao oficial.
Fonte: https://render.com/docs/web-services

## 3. Configure o build command

Use:

```bash
npm install && npm run prisma:generate && npm run build
```

Motivo:

- `npm install` instala dependencias.
- `npm run prisma:generate` gera o Prisma Client.
- `npm run build` compila o TypeScript.

## 4. Configure o start command

Use:

```bash
npm start
```

O script `start` ja aponta para `dist/server.js`.

## 5. Configure as variaveis de ambiente

No Render, defina:

- `DATABASE_URL`: string de conexao do banco PostgreSQL no Neon.
- `JWT_SECRET`: chave longa e aleatoria.
- `NODE_ENV`: `production`.

Nao coloque a connection string real no codigo nem no repositorio.

### Sobre o banco

Se o Render e o Neon estiverem na mesma regiao, prefira a URL do banco mais proxima disponivel no painel do provedor para reduzir latencia.
Fonte: https://render.com/docs/postgresql-creating-connecting

## 6. Rodar migrations e seed

Se o banco do Render estiver vazio, rode as migrations antes de subir dados.

Comandos:

```bash
cd api
npm run prisma:deploy
npm run db:seed
```

Para desenvolvimento local, `npm run prisma:migrate` continua valendo.

## 7. Teste o health check

Depois do deploy, acesse:

```text
/health
```

Se estiver tudo certo, a API deve responder com sucesso.

## 8. Como trocar a URL da API no Flutter

O app foi preparado para ler a URL da API via `dart-define`.

### Rodando localmente

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3333
```

### Rodando contra o Render

```bash
flutter run --dart-define=API_BASE_URL=https://SEU-SERVICO.onrender.com
```

Use a URL HTTPS do servico no Render.
O app adiciona `/api` automaticamente, entao voce pode informar a base do
servico sem o sufixo.

### Alternativa no VS Code

Se preferir, configure o argumento `--dart-define` na sua configuracao de execucao do Flutter.

## Checklist rapido

- `build` existe.
- `start` existe.
- `prisma:deploy` existe.
- `PORT` vem do ambiente.
- `DATABASE_URL` vem do ambiente.
- `JWT_SECRET` vem do ambiente.
- O servidor usa `0.0.0.0`.
- `/health` esta disponivel.
- O Flutter aponta para a API via `API_BASE_URL`.

## Observacoes

- O plano gratuito do Render pode ter limites e comportamento de inatividade apos periodos sem uso.
- Para demo de portfolio, isso e suficiente desde que voce teste o endpoint antes da gravacao.
