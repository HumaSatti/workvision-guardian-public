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
- Role-based access control with granular permissions
- Biometric enrollment and identity management

### 📅 Workforce Scheduling (Rota)
- AI-assisted shift planning and optimisation
- Working Time Directive (WTD) compliance enforcement
- Real-time attendance reconciliation
- Zone-to-shift auto-assignment

### 👁️ Employee Monitoring
- Camera zone management and edge device integration
- Activity session tracking and productivity scoring
- Dispute management with multi-level escalation workflows
- AI-driven identity resolution
- Privacy-preserving biometric face recognition
- Continuous learning from human-verified decisions

### 💰 Payroll
- Multi-currency payroll processing
- Integration with scheduling for accurate hours calculation
- Audit trail for every payroll action

### 📊 Financial Intelligence (Fin-Intel)
- Anomaly detection on financial transactions
- Compliance controls aligned with PCI DSS, GDPR, NIST CSF, SOC 2
- AI-powered forecasting and reporting
- Secure file ingestion pipeline

### 🎧 Customer Helpdesk (AI-Powered)
- Multi-channel ticket management (email, e-commerce platforms, social DMs, messaging apps)
- AI triage with intent classification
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

The platform is delivered as a containerised, multi-tier application:

```
┌─────────────────────────────────────────────┐
│             Client Browser                  │
│        Single-Page Application              │
└──────────────────┬──────────────────────────┘
                   │ HTTPS / WebSocket
┌──────────────────▼──────────────────────────┐
│          Reverse Proxy (TLS edge)           │
└──────────────────┬──────────────────────────┘
                   │
┌──────────────────▼──────────────────────────┐
│          Application Backend                │
│   Auth · API · Services · Realtime          │
└──────┬──────────────────────┬───────────────┘
       │                      │
┌──────▼──────┐       ┌───────▼─────────┐
│  Database   │       │  Cache & Queue  │
│  (per-tenant│       │  (async tasks)  │
│   isolation)│       └─────────────────┘
└─────────────┘
```

### Multi-Tenant Isolation
Each tenant organisation gets a **dedicated database schema** — tenant A can never access tenant B's data, even if they share the same database instance. Row-level security is enforced at the database layer as an additional safeguard.

### AI / ML Pipeline
- **Demand Forecasting** — predicts staffing needs from historical patterns
- **Skill Matching** — matches employees to workstations using embedding similarity
- **Schedule Optimisation** — algorithmic shift optimisation
- **Face Recognition** — sub-millisecond identity matching with consent gating
- **Intent Classification** — fine-tunable language model for helpdesk triage
- **Anomaly Detection** — statistical models for financial anomaly identification
- **Federated Learning** — privacy-preserving model improvement across tenants with differential-privacy guarantees

---

## Security Architecture

WorkVision Guardian is built with **security-first principles**:

- **Zero Trust** — every request is authenticated and authorised; no implicit trust
- **Token-Based Authentication** — all API endpoints require a valid signed token
- **Role-Based Access Control** — granular permissions per module per role
- **Tenant Isolation** — dedicated database schemas with row-level security
- **Encrypted Backups** — strong symmetric encryption with key derivation
- **Biometric Privacy** — encrypted biometric templates; GDPR erasure supported
- **Differential Privacy** — federated learning bounded by configurable privacy budget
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

WorkVision Guardian is delivered as a containerised stack and supports production deployment behind a TLS-terminating reverse proxy.

Automated CI/CD handles:
- Backend test suite
- Frontend build verification
- Code quality checks
- Security scanning
- Container image build and push
- Staging and production deployment

---

## Modules at a Glance

| Module | Status | Highlights |
|--------|--------|-----------|
| Organisation & HR | ✅ Production Ready | Multi-level hierarchy, full audit trail |
| Workforce Scheduling | ✅ Production Ready | WTD enforcement, AI-assisted planning |
| Employee Monitoring | ✅ Production Ready | Privacy-preserving identity resolution |
| Payroll | ✅ Production Ready | Multi-currency, audit trail |
| Financial Intelligence | ✅ Production Ready | AI anomaly detection + forecasting |
| Customer Helpdesk | ✅ Production Ready | Multi-channel, federated learning |
| Compliance | ✅ Production Ready | GDPR, PCI DSS, WTD, SOC 2 |
| Uniform Detection | ✅ Production Ready | CV-based, human review gate |
| Rota ↔ Monitoring | ✅ Production Ready | Real-time shift-activity linking |

---

## About

WorkVision Guardian is proprietary software. This repository contains **public documentation only** — no source code, no credentials, no internal configuration.

For commercial enquiries, please contact through GitHub.

---

*Built with ❤️ — AI-powered, security-first, multi-tenant by design.*
