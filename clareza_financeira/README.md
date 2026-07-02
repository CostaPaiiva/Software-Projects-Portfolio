# Clareza Financeira

![Status](https://img.shields.io/badge/status-em%20desenvolvimento-0A2540?style=for-the-badge)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Prisma](https://img.shields.io/badge/Prisma-2D3748?style=for-the-badge&logo=prisma&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)

Clareza Financeira is a mobile-first finance portfolio app built to organize personal money management with a clean UI, real CRUD flows and a full-stack architecture based on Flutter + Node.js.

## Overview

The project simulates a real financial product and was designed to showcase:

- A polished mobile app experience.
- A REST API with authentication and business rules.
- A structured database layer with Prisma and PostgreSQL.
- Dashboard visualization with charts, totals and monthly evolution.
- Demo screens that look real but stay intentionally non-operational.

## Product Highlights

- Authentication with login, register and forgot-password screen.
- CRUD for transactions, categories, budgets and financial goals.
- Dashboard with balance, latest transactions, expense breakdown and monthly chart.
- Insight section with generated feedback from the user financial data.
- Portfolio-ready UI with consistent spacing, cards and visual hierarchy.
- Secure architecture: the mobile app never connects directly to Neon.

## Mobile App

The Flutter app is the product front-end. It focuses on:

- Fast navigation between finance features.
- A mobile dashboard that prioritizes clarity over clutter.
- Forms for daily finance operations.
- Placeholder experiences for premium-looking demo pages.
- Secure token storage with `flutter_secure_storage`.

Main mobile flows:

- Sign in and sign up.
- View dashboard summary.
- Create, edit and delete transactions.
- Manage categories and budget limits.
- Track goals and progress.
- Inspect insights and demo-only screens.

## Backend

The backend is a Node.js + Express + TypeScript API responsible for:

- Authentication with JWT.
- Validation with Zod.
- Data persistence with Prisma.
- Business rules for budgets, goals, categories and transactions.
- Dashboard aggregation and insights generation.

API principles:

- `DATABASE_URL` comes from environment variables.
- `JWT_SECRET` comes from environment variables.
- The app runs locally during development and can be deployed to Render.
- The mobile app consumes the API over HTTP only.

## Architecture

```text
Flutter Mobile App -> REST API (Node.js) -> Prisma ORM -> PostgreSQL (Neon)
```

Reference docs:

- [Architecture](docs/architecture.md)
- [Database guide](docs/database.md)
- [API testing guide](docs/testing-api.md)
- [Render deploy guide](docs/deploy-render.md)

## Tech Stack

### Frontend

- Flutter
- Dart
- Provider
- `flutter_secure_storage`
- `fl_chart`
- `google_fonts`

### Backend

- Node.js
- Express
- TypeScript
- Prisma
- JWT
- bcryptjs
- Zod
- date-fns

### Database and Infrastructure

- PostgreSQL
- Neon
- Render

## Demo Credentials

Use the seeded account after running the database seed:

- Email: `teste@gmail.com`
- Password: `123456`

## Local Setup

### 1. Backend

```bash
cd api
npm install
cp .env.example .env
```

Set these environment variables in `api/.env`:

- `DATABASE_URL`: PostgreSQL connection string.
- `JWT_SECRET`: long random secret.
- `PORT`: optional, defaults to `3333`.

Run the backend:

```bash
npm run prisma:migrate
npm run db:seed
npm run dev
```

The API runs at `http://localhost:3333`.

### 2. Mobile App

```bash
cd ../mobile
flutter pub get
flutter run
```

To point the app to a custom API URL:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:3333
```

For Android emulator, `10.0.2.2` is the default host alias.
The app adds `/api` automatically, so `http://localhost:3333` and
`http://localhost:3333/api` both work.

## Render Deploy

If you want to publish the backend for free on Render, follow:

- [Deploy to Render](docs/deploy-render.md)

Recommended production commands:

```bash
npm install && npm run prisma:generate && npm run build
npm start
```

## Project Structure

```text
.
|-- api/                 # Backend API, Prisma schema, seed and migrations
|-- mobile/              # Flutter application
|-- docs/                # Technical docs, deploy and testing guides
`-- README.md
```

## What Is Real vs Demo

### Real features

- Authentication
- Transactions CRUD
- Categories CRUD
- Budgets CRUD
- Goals CRUD
- Dashboard data
- Insights generation

### Demo-only screens

- Coming soon screens
- Visual-only product-style pages

## Screenshots

Add your portfolio screenshots in `docs/images/` and reference them here.

Suggested captures:

- Login screen
- Dashboard
- Transactions list
- Budgets screen
- Goals screen

## Testing Checklist

- `.env` is not versioned.
- No real connection string is hardcoded.
- Flutter does not connect directly to Neon.
- API starts locally.
- Migrations exist and run.
- Seed works.
- Login and register work.
- Main CRUD flows work.
- Dashboard loads.
- Goals and budgets work.
- Demo screens stay visual-only.

## Notes

- The repository is ready for a public GitHub portfolio presentation.
- Keep the real `.env` out of Git.
- Update the API URL through `API_BASE_URL` when switching environments.
