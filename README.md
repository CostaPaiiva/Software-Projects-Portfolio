# Software Projects Portfolio

<p>
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-Mobile-02569B?style=flat-square&logo=flutter&logoColor=white">
  <img alt="Node.js" src="https://img.shields.io/badge/Node.js-TypeScript-339933?style=flat-square&logo=nodedotjs&logoColor=white">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-Prisma-4169E1?style=flat-square&logo=postgresql&logoColor=white">
  <img alt="AWS / LocalStack" src="https://img.shields.io/badge/AWS-LocalStack-FF9900?style=flat-square&logo=amazonaws&logoColor=white">
  <img alt="Terraform" src="https://img.shields.io/badge/Terraform-IaC-7B42BC?style=flat-square&logo=terraform&logoColor=white">
  <img alt="Python" src="https://img.shields.io/badge/Python-3.12-3776AB?style=flat-square&logo=python&logoColor=white">
  <img alt="Cloud Security" src="https://img.shields.io/badge/Cloud_Security-Active-2EA44F?style=flat-square&logo=cloudflare&logoColor=white">
</p>

Multi-domain portfolio featuring **Software Engineering, Mobile, Data Engineering, and Cloud Security / DevSecOps** projects.

---

## Overview

| Item | Description |
|---|---|
| **Focus** | End-to-end software delivery, clean architecture, API design, data engineering, and secure cloud engineering |
| **Highlights** | **[Clareza Financeira](./clareza_financeira/README.md)** (`Flutter` + `Node.js/TypeScript` + `PostgreSQL`) & **[Cloud DataLake Sentinel](./cloud-datalake-sentinel/README.md)** (`Terraform` + `AWS/LocalStack` + `Python` + `PostgreSQL SIEM`) |
| **Security & DevSecOps** | IAM least privilege, KMS encryption, container hardening, Trivy auditing, and SQL-based detection engineering |

---

## Projects & Roadmap

| Project | Domain | Stack | Status | Link |
|---|---|---|---|---|
| **clareza_financeira** | Mobile & Backend API | `Flutter`, `Dart`, `Node.js`, `Express`, `TypeScript`, `Prisma`, `PostgreSQL`, `JWT`, `Zod` | ✅ Active | [Open project](./clareza_financeira/README.md) |
| **cloud-datalake-sentinel** | Cloud Security, DevSecOps & Data Engineering | `Terraform`, `AWS (LocalStack)`, `Python`, `Pydantic`, `PostgreSQL`, `Docker`, `Trivy`, `SIEM SQL` | ✅ Active | [Open project](./cloud-datalake-sentinel/README.md) |
| **Web & Automation** | Full-Stack Web & Scripts | `TypeScript`, `Python`, `APIs` | 🚧 Planned | Coming soon |

---

## Featured Project Preview — Clareza Financeira

A full-stack personal finance platform with JWT authentication, REST API (`Express + Prisma + PostgreSQL/Neon`), interactive charts (`fl_chart`), offline demo mode, and secure token storage (`flutter_secure_storage`).

| Dashboard | Monthly Evolution | Goals |
| :---: | :---: | :---: |
| ![Dashboard](clareza_financeira/docs/images/dashboard.jpg) | ![Monthly Evolution](clareza_financeira/docs/images/monthly-evolution.jpg) | ![Goals](clareza_financeira/docs/images/goals.jpg) |

---

## Featured Project — Cloud DataLake Sentinel

A cloud Data Lake & Security Engineering platform (`AWS via LocalStack + Terraform + Python + PostgreSQL 16`) built with **Defense in Depth**, **Shift-Left DevSecOps**, **CloudTrail Attack Simulation**, and **SQL SIEM Detection Engineering**:

- **Data Engineering:** Medallion S3 layout (`raw/`, `curated/`, `quarantine/`), strict Pydantic contracts (`extra="forbid"`), deterministic SHA-256 idempotency, and domain-separated PostgreSQL schemas (`analytics`, `quarantine`, `security`).
- **Cloud Security & DevSecOps:** Terraform-provisioned KMS CMK + encrypted S3 with Block Public Access & TLS enforcement, short-lived STS `AssumeRole` + Secrets Manager (zero hardcoded credentials), hardened non-root Docker container (`UID 10001`, `read_only`, `cap_drop: ALL`), and Trivy audits (0 secrets, 0 HIGH/CRITICAL IaC issues, 0 CVEs).
- **Blue Team & Detection Engineering:** Controlled offensive ingestion probes (SQLi, SSRF, Poisoning), 23 simulated CloudTrail events, and a SQL SIEM (`detect.py`) running under a read-only PostgreSQL role (`sentinel_analyst_ro`) with 4 correlation rules.

```mermaid
flowchart LR
    API["Kraken API & Probes"] --> ETL["Hardened Python ETL\n(UID 10001 | Pydantic)"]
    ETL --> STS["AWS STS + Secrets Manager"]
    ETL --> S3["S3 Data Lake (SSE-KMS)\nraw / curated / quarantine"]
    ETL --> PG["PostgreSQL 16\n(analytics & quarantine)"]
    SIM["CloudTrail Simulator"] --> PG_S["security.cloudtrail_events"]
    PG_S --> SIEM["SQL SIEM (detect.py)\nRead-Only Role"]
```

---

## Architecture Highlights (`clareza_financeira`)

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
├── cloud-datalake-sentinel/
│   ├── infra/               # Terraform IaC (KMS CMK, S3 Data Lake, IAM/STS, Secrets Manager)
│   ├── sql/                 # PostgreSQL schemas (analytics, quarantine, security) & read-only role
│   ├── pipeline/            # Hardened Docker ETL (Python + Pydantic + boto3 + psycopg)
│   ├── security/            # CloudTrail attack simulator
│   ├── detection/           # SQL SIEM correlation engine
│   ├── docker-compose.yml   # LocalStack + PostgreSQL 16 + hardened ETL profile
│   └── README.md            # Complete project documentation & reproduction guide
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

## Quick Start (`cloud-datalake-sentinel`)

```bash
cd cloud-datalake-sentinel
cp .env.example .env
docker compose up -d
# Provision Terraform (LocalStack), apply SQL schema, run hardened ETL & SIEM
```

> See [cloud-datalake-sentinel/README.md](./cloud-datalake-sentinel/README.md) for the full step-by-step reproduction guide, Terraform commands, Trivy audits, and SIEM detection output.

---

## Contact

- **GitHub:** [CostaPaiiva](https://github.com/CostaPaiiva)
- **LinkedIn:** [thiagopaiiva](https://www.linkedin.com/in/thiagopaiiva/)
