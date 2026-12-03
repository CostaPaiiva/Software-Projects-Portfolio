# Software Projects Portfolio

<p>
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-Mobile-02569B?style=flat-square&logo=flutter&logoColor=white">
  <img alt="Node.js" src="https://img.shields.io/badge/Node.js-TypeScript-339933?style=flat-square&logo=nodedotjs&logoColor=white">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-Prisma-4169E1?style=flat-square&logo=postgresql&logoColor=white">
  <img alt="Cloud Security" src="https://img.shields.io/badge/Cloud_Security-Roadmap-E24329?style=flat-square&logo=cloudflare&logoColor=white">
</p>

Multi-domain portfolio featuring **Software Engineering, Mobile, Web, and Automation** projects — expanding into **Cloud Security**.

---

## Overview

| Item | Description |
|---|---|
| **Focus** | End-to-end software delivery, clean architecture, API design, and secure engineering |
| **Current Highlight** | **[Clareza Financeira](./clareza_financeira/README.md)** — Full-stack personal finance mobile app (`Flutter` + `Node.js/TypeScript` + `Prisma/PostgreSQL`) |
| **Expanding Into** | Cloud Security (IAM least privilege, network hardening, IaC security checks, and automation) |

---

## Projects & Roadmap

| Project | Domain | Stack | Status | Link |
|---|---|---|---|---|
| **clareza_financeira** | Mobile & Backend API | `Flutter`, `Dart`, `Node.js`, `Express`, `TypeScript`, `Prisma`, `PostgreSQL`, `JWT`, `Zod` | ✅ Active | [Open project](./clareza_financeira/README.md) |
| **Cloud Security Lab** | Cloud Security & DevSecOps | `IAM`, `Terraform / IaC`, `Linux Hardening`, `Security Automation` | 🚧 Planned | Coming soon |
| **Web & Automation** | Full-Stack Web & Scripts | `TypeScript`, `Python`, `APIs` | 🚧 Planned | Coming soon |

---

## Featured Project Preview — Clareza Financeira

A full-stack personal finance platform with JWT authentication, REST API (`Express + Prisma + PostgreSQL/Neon`), interactive charts (`fl_chart`), offline demo mode, and secure token storage (`flutter_secure_storage`).

| Dashboard | Monthly Evolution | Goals |
| :---: | :---: | :---: |
| ![Dashboard](clareza_financeira/docs/images/dashboard.jpg) | ![Monthly Evolution](clareza_financeira/docs/images/monthly-evolution.jpg) | ![Goals](clareza_financeira/docs/images/goals.jpg) |

---

## Architecture Highlights

```mermaid
flowchart LR
    M[Flutter App<br/>Provider + Secure Storage + fl_chart] -->|HTTPS / JWT| A[Node.js REST API<br/>Express + TypeScript + Zod]
    A --> P[Prisma ORM]
    P --> DB[(PostgreSQL / Neon)]
```

---

## Repository Structure

```text
Software-Projects-Portfolio/
├── clareza_financeira/
│   ├── api/                 # Node.js + Express + TypeScript + Prisma REST API
│   ├── mobile/              # Flutter cross-platform mobile application
│   ├── docs/                # Architecture, API, database, deploy docs & screenshots
│   └── README.md            # Detailed project documentation
└── README.md                # Portfolio overview and roadmap
```

---

## Quick Start (`clareza_financeira`)

### 1. Backend API
```bash
cd clareza_financeira/api
npm install
cp .env.example .env
npx prisma generate
npx prisma migrate dev
npm run dev
```

### 2. Mobile App (Flutter)
```bash
cd clareza_financeira/mobile
flutter pub get
flutter run
```

> See [clareza_financeira/README.md](./clareza_financeira/README.md) and [clareza_financeira/docs/INDEX.md](./clareza_financeira/docs/INDEX.md) for full API endpoints, database schema, and Render deployment instructions.

---

## Contact

- **GitHub:** [CostaPaiiva](https://github.com/CostaPaiiva)
- **LinkedIn:** [thiagopaiiva](https://www.linkedin.com/in/thiagopaiiva/)
