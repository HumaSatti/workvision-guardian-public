# Customer Helpdesk Module — Feature Guide

WorkVision Guardian's AI-powered Customer Helpdesk is designed for e-commerce and retail businesses managing customer queries across multiple channels.

## Supported Channels

| Channel | Type |
|---------|------|
| Email | Inbound/Outbound |
| E-commerce | Orders, refunds, returns |
| E-commerce Platfrom FBA | SP-API notifications |
| TikTok Shop | Order management |
| Facebook DM | Social support |
| Instagram DM | Social support |
| WhatsApp | Messaging |
| Courier services| Delivery tracking |
| Trustpilot | Review management |

## AI Triage System

Every incoming ticket is automatically classified by our AI engine:

**6 Intent Categories with 25 specific intents:**
- Order Issues 
- Product Issues 
- Returns & Refunds
- General Queries 
- Complaints 
- Feedback (positive, negative, suggestions)

## Resolution Flow

```
Incoming Ticket
      │
      ▼
  AI Triage (classify intent + sentiment)
      │
      ├─ Confidence ≥ 90% + Neutral sentiment → Auto-Resolve
      │
      ├─ Confidence 75–89% → Draft for Agent Review
      │
      └─ Confidence < 75% OR Angry/Frustrated → Escalate to Human
```

## Priority Matrix

| Priority | First Response | Resolution |
|----------|---------------|-----------|
| P0 Critical | 1 min | 5 min |
| P1 High | 2 min | 15 min |
| P2 Medium | 5 min | 1 hour |
| P3 Low | 15 min | 4 hours |
| P4 Trivial | 1 hour | 24 hours |

## Privacy & Data Handling

- Customer data is isolated per tenant organisation
- All channel credentials encrypted at rest
- Webhook payloads processed asynchronously
- GDPR right-to-erasure supported for customer profiles
- No raw message content stored beyond retention policy
