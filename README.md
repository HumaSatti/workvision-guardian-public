# WorkVision Guardian

> AI-powered, multi-tenant workforce management and monitoring platform built for modern enterprises.

[![License: Proprietary](https://img.shields.io/badge/License-Proprietary-red.svg)](LICENSE)
[![Platform: Multi-Tenant SaaS](https://img.shields.io/badge/Platform-Multi--Tenant%20SaaS-blue.svg)]()
[![AI Powered](https://img.shields.io/badge/AI-Powered-brightgreen.svg)]()
[![Security: Enterprise Grade](https://img.shields.io/badge/Security-Enterprise%20Grade-orange.svg)]()

---

## What is WorkVision Guardian?

WorkVision Guardian is an enterprise-grade, AI-powered platform that helps organisations manage their workforce intelligently — combining real-time monitoring, scheduling, compliance, financial intelligence, and customer support into a single unified platform.

It is built from the ground up as a **multi-tenant SaaS** system, meaning every client organisation gets a fully isolated, secure environment with their own data, roles, and configurations.

---

## Core Modules

### 🏢 Organisation & HR
- Multi-level organisation structure (tenants → branches → departments)
- Employee lifecycle management
- Role-based access control (RBAC) with granular permissions
- Biometric enrollment and identity management

### 📅 Workforce Scheduling (Rota)
- AI-assisted shift planning and optimisation
- Working Time Directive (WTD) compliance enforcement
- Real-time attendance reconciliation
- Zone-to-shift auto-assignment

### 👁️ Employee Monitoring
- Camera zone management and edge device integration
- Activity session tracking and productivity scoring
- Dispute management with escalation workflows
- AI-driven identity resolution
- Biometric face recognition with pgvector similarity search
- Continuous learning from human-verified decisions

### 💰 Payroll
- Multi-currency payroll processing
- Integration with scheduling for accurate hours calculation
- Audit trail for every payroll action

### 📊 Financial Intelligence (Fin-Intel)
- Anomaly detection on financial transactions
- PCI DSS, GDPR, NIST CSF, SOC 2 compliance controls
- AI-powered forecasting and reporting
- Secure file ingestion pipeline

### 🎧 Customer Helpdesk (AI-Powered)
- Multi-channel ticket management (email, Shopify, Amazon, social DMs, WhatsApp)
- AI triage with intent classification (25 intent types across 6 categories)
- Automatic resolution for high-confidence tickets
- SLA enforcement with priority matrix
- Federated learning for continuous AI improvement

### 🔒 Compliance
- Automated compliance monitoring
- Runtime exemption management
- Regulatory audit trails
- GDPR data subject rights enforcement

### 👔 Uniform Detection
- Computer vision-based uniform compliance checking
- Human review workflow before any HR action
- GDPR-compliant snapshot handling

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                     Client Browser                       │
│              React SPA (TypeScript + Vite)              │
└─────────────────────────┬───────────────────────────────┘
                          │ HTTPS / WebSocket
┌─────────────────────────▼───────────────────────────────┐
│                   Nginx (Reverse Proxy)                  │
│               SSL termination + routing                  │
└─────────────────────────┬───────────────────────────────┘
                          │
┌─────────────────────────▼───────────────────────────────┐
│              FastAPI Application (Python 3.11)           │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌───────────┐  │
│  │   Auth   │ │   API    │ │ Services │ │  WebSocket│  │
│  │  (JWT)   │ │ Routers  │ │  Layer   │ │  Handlers │  │
│  └──────────┘ └──────────┘ └──────────┘ └───────────┘  │
└──────┬──────────────────────────────┬───────────────────┘
       │                              │
┌──────▼──────┐              ┌────────▼───────┐
│  PostgreSQL │              │  Redis / Celery │
│ (pgvector)  │              │  Task Queue     │
│ Multi-schema│              │                 │
│  Isolation  │              └─────────────────┘
└─────────────┘
```

### Multi-Tenant Isolation
Each tenant organisation gets a **dedicated PostgreSQL schema** — tenant A can never access tenant B's data, even if they share the same database instance. Row-level security (RLS) is enforced at the database layer as an additional safeguard.

### AI / ML Pipeline
- **Demand Forecasting** — predicts staffing needs from historical patterns
- **Skill Matching** — matches employees to workstations using embedding similarity
- **Schedule Optimisation** — genetic algorithm for shift optimisation
- **Face Recognition** — pgvector HNSW index for sub-millisecond candidate retrieval
- **Intent Classification** — fine-tunable DistilBERT model for helpdesk triage
- **Anomaly Detection** — statistical models for financial anomaly identification
- **Federated Learning** — privacy-preserving model improvement across tenants with differential privacy (ε budget enforcement)

---

## Technology Stack

| Layer | Technology |
|-------|-----------|
| Backend API | Python 3.11, FastAPI |
| Frontend | React 18, TypeScript, Vite |
| Database | PostgreSQL 15 with pgvector |
| Cache / Queue | Redis 7, Celery |
| Containerisation | Docker, Docker Compose |
| Reverse Proxy | Nginx |
| Authentication | JWT (RS256) |
| AI/ML | PyTorch, Transformers (DistilBERT), pgvector |
| CI/CD | GitHub Actions |
| Security | Argon2 password hashing, AES-256 encrypted backups |

---

## Security Architecture

WorkVision Guardian is built with **security-first principles**:

- **Zero Trust** — every request is authenticated and authorised; no implicit trust
- **JWT Authentication** — all API endpoints require a valid token (RS256 signed)
- **Role-Based Access Control** — granular permissions per module per role
- **Tenant Isolation** — dedicated database schemas with RLS enforcement
- **Encrypted Backups** — AES-256-CBC with PBKDF2 (600,000 iterations)
- **Biometric Privacy** — encrypted biometric templates; GDPR erasure supported
- **Differential Privacy** — federated learning bounded by configurable ε budget
- **Audit Trail** — every data change logged with user, timestamp, and diff
- **File Upload Security** — all uploads scanned before write-to-disk

---

## Compliance

The platform is designed to support compliance with:

- **GDPR** — data minimisation, retention policies, right to erasure, DPA logging
- **PCI DSS** — transaction encryption, access control, file scanning
- **Working Time Directive (WTD)** — automated enforcement of rest periods, shift caps
- **SOC 2** — availability, integrity, and confidentiality controls
- **NIST CSF** — anomaly detection, incident response, backup verification

---

## Deployment

WorkVision Guardian is deployed as a containerised stack using Docker Compose (development) and supports production deployment behind Nginx with SSL.

Automated CI/CD via GitHub Actions handles:
- Backend test suite (pytest with PostgreSQL service)
- Frontend build verification (TypeScript + Vite)
- Code quality checks (Black, isort, Flake8)
- Security scanning (Trivy)
- Docker image build and push
- Staging and production deployment via SSH

---

## Modules at a Glance

| Module | Status | Highlights |
|--------|--------|-----------|
| Organisation & HR | ✅ Production Ready | Multi-level hierarchy, 6-column audit models |
| Workforce Scheduling | ✅ Production Ready | WTD enforcement, AI-assisted planning |
| Employee Monitoring | ✅ Production Ready | Phase 1–4B complete, pgvector face index |
| Payroll | ✅ Production Ready | Multi-currency, audit trail |
| Financial Intelligence | ✅ Production Ready | 14 models, 27 services, AI anomaly detection |
| Customer Helpdesk | ✅ Production Ready | 25 intents, multi-channel, federated learning |
| Compliance | ✅ Production Ready | GDPR, PCI DSS, WTD, SOC 2 |
| Uniform Detection | ✅ Production Ready | CV-based, human review gate |
| Rota ↔ Monitoring | ✅ Production Ready | Real-time shift-activity linking |

---

## About

WorkVision Guardian is proprietary software. This repository contains **public documentation only** — no source code, no credentials, no internal configuration.

For commercial enquiries, please contact through GitHub.

---

*Built with ❤️ — AI-powered, security-first, multi-tenant by design.*
