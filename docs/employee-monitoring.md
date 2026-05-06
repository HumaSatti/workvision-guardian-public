# Employee Monitoring Module — Feature Guide

WorkVision Guardian's monitoring system provides ethical, privacy-preserving employee activity tracking for workplace safety and productivity insights.

## Core Capabilities

### Camera Zone Management
- Define monitoring zones mapped to physical areas
- Associate edge devices (cameras) to zones
- Real-time activity session tracking

### Identity Resolution
- Biometric face recognition for attendance verification
- pgvector-powered similarity search for fast candidate matching
- Human-in-the-loop review for low-confidence identifications
- Manager review workflow before any identity is confirmed

### Productivity Scoring
- Activity session analysis
- Configurable scoring rules per zone/role
- No keystroke or screen capture — camera zone presence only

### Dispute Management
- Employees can dispute any monitoring record
- Four-level escalation workflow (L1 → L4)
- Manager review required before any HR action
- Full audit trail of every decision

### Safety Incident Tracking
- Incident logging with zone context
- Automated SLA enforcement on response times
- Configurable escalation rules per severity

## Privacy Principles

WorkVision Guardian's monitoring module is designed with **privacy by design**:

1. **Consent First** — Biometric enrollment requires explicit, recorded employee consent
2. **Proportionality** — Only presence/absence data collected, no invasive tracking
3. **Human Review** — AI suggestions always reviewed by a human before action
4. **Right to Dispute** — Every employee can challenge any monitoring record
5. **Data Minimisation** — Raw footage never stored; only derived activity events
6. **Erasure Support** — Biometric data can be fully revoked and deleted
7. **Encryption** — All biometric templates encrypted at rest

## Compliance

- GDPR Article 9 (biometric data as special category)
- ICO Biometric Data guidance
- Working Time Directive integration (shift vs actual hours)
- Audit logs retained per configurable retention policy
