# Public Repo Publishing Checklist

Before adding or editing **any** content in this public repository, work through every item below. The GitHub Action will scan automatically, but this checklist catches issues before they reach GitHub.

---

## Before Every Commit

### Content Rules — What Is Allowed

- [ ] Content is descriptive / marketing text only (features, benefits, how-it-works)
- [ ] Any code examples are **generic / fictional** (no real routes, no real models, no real column names)
- [ ] No screenshots containing UUIDs, internal IDs, tenant codes, or real email addresses
- [ ] Architecture diagrams show only generic layer names (Frontend / API / Database) — no internal hostnames
- [ ] Pricing or SLA figures are intentionally public-facing information

### Content Rules — What Is NEVER Allowed

- [ ] No `.py`, `.ts`, `.tsx`, `.js`, `.sql` or any source code files
- [ ] No configuration files (`.env`, `.yml`, `.json`, `.toml`, `.ini`, `.conf`)
- [ ] No real API endpoint paths (e.g. `/api/v1/tenants/{id}/employees`)
- [ ] No internal database table or column names
- [ ] No internal schema names (e.g. `tenant_org_*`)
- [ ] No Docker container names (e.g. `gpuai-lab-web`)
- [ ] No internal IP addresses or hostnames
- [ ] No UUIDs from production or staging systems
- [ ] No credentials of any kind (tokens, passwords, keys, connection strings)
- [ ] No private key PEM blocks
- [ ] No JWT tokens (even expired ones)
- [ ] No real customer or employee names / emails from the system

### Run the Local Safety Check

```bash
bash scripts/check-safe-to-publish.sh
```

The script must exit with `✅ All checks passed` before you commit. If it fails, fix the issues — do not bypass or force push.

---

## After Pushing

- [ ] GitHub Actions workflow `Security Guard` shows green in [Actions tab](../../actions)
- [ ] No new security alert issues were opened automatically
- [ ] The content reads correctly in the GitHub repository preview

---

## If the Safety Check Blocks a Commit

1. Read the error message carefully — it tells you exactly what was flagged
2. Edit the file to remove or genericise the flagged content
3. Run `bash scripts/check-safe-to-publish.sh` again until it passes
4. **Never** use `git commit --no-verify` to bypass the hook
5. **Never** force-push to undo a blocked commit — clean your local branch instead

---

## Safe vs Unsafe Examples

| ✅ SAFE to publish | ❌ NEVER publish |
|--------------------|-----------------|
| "Supports PostgreSQL for multi-tenant data isolation" | `DATABASE_URL=postgresql://user:pass@db:5432/workvision` |
| "AI triage classifies tickets into 6 categories" | `@router.post("/api/v1/helpdesk/tickets")` |
| "Each organisation gets an isolated data environment" | `tenant_org_nonstop_blessings_lt_905d18` |
| Architecture diagram with boxes labelled "API Layer" | Internal IP: `10.0.0.5` |
| "Supports Shopify, Amazon, and email channels" | `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx` |
| Generic flow diagram showing Ticket → AI → Human | `class TicketService(Base):\n  id = Column(UUID...)` |
| "Predicts staffing needs using historical sales data" | `secret_key = "my-real-secret-32chars"` |
