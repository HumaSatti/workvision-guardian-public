#!/usr/bin/env bash
# =============================================================================
# WorkVision Guardian — Public Repo Pre-Commit Safety Check
# =============================================================================
# Runs automatically as a git pre-commit hook (installed by install-git-hooks.sh)
# Also run manually:  bash scripts/check-safe-to-publish.sh
# =============================================================================

set -euo pipefail

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

FAIL=0
WARN=0

header() { echo -e "\n${CYAN}${BOLD}$1${RESET}"; }
error()  { echo -e "  ${RED}❌ $1${RESET}"; FAIL=1; }
warn()   { echo -e "  ${YELLOW}⚠️  $1${RESET}"; WARN=1; }
ok()     { echo -e "  ${GREEN}✅ $1${RESET}"; }

# Get staged files (pre-commit) or all tracked files (manual run)
if git rev-parse --verify HEAD >/dev/null 2>&1; then
  STAGED=$(git diff --cached --name-only 2>/dev/null || true)
  ALL_FILES=$(git ls-files)
else
  STAGED=$(git diff --cached --name-only 2>/dev/null || true)
  ALL_FILES=$(git ls-files)
fi

# =============================================================================
# RULE 1 — Forbidden file types
# =============================================================================
header "Rule 1: Checking file types..."

FORBIDDEN_EXTS=$(echo "$ALL_FILES" | grep -E '\.(py|ts|tsx|js|jsx|mjs|cjs|sql|sh|bash|env|pem|key|p12|pfx|crt|cer|yml|yaml|json|toml|cfg|ini|conf)$' \
  | grep -vE '^(\.github/|scripts/check-safe-to-publish\.sh|scripts/install-git-hooks\.sh)' \
  || true)

if [ -n "$FORBIDDEN_EXTS" ]; then
  error "Forbidden file types detected:"
  echo "$FORBIDDEN_EXTS" | while read f; do echo -e "    ${RED}→ $f${RESET}"; done
  echo -e "  ${RED}Only .md, .txt, .rst, and images (.png/.jpg/.svg) are allowed.${RESET}"
else
  ok "No forbidden file types"
fi

# =============================================================================
# RULE 2 — GitHub tokens
# =============================================================================
header "Rule 2: Scanning for GitHub tokens..."

if echo "$ALL_FILES" | xargs grep -lE 'ghp_[A-Za-z0-9]{36,}|ghs_[A-Za-z0-9]{36,}|gho_[A-Za-z0-9]{36,}|github_pat_[A-Za-z0-9_]{36,}' 2>/dev/null | grep -q .; then
  error "GitHub token detected — remove immediately before committing"
else
  ok "No GitHub tokens found"
fi

# =============================================================================
# RULE 3 — AWS / Cloud credentials
# =============================================================================
header "Rule 3: Scanning for cloud credentials..."

if echo "$ALL_FILES" | xargs grep -lE 'AKIA[0-9A-Z]{16}' 2>/dev/null | grep -q .; then
  error "AWS access key detected"
elif echo "$ALL_FILES" | xargs grep -lE 'sk-[A-Za-z0-9]{32,}|sk-ant-[A-Za-z0-9\-_]{32,}' 2>/dev/null | grep -q .; then
  error "OpenAI/Anthropic API key detected"
else
  ok "No cloud credentials found"
fi

# =============================================================================
# RULE 4 — Database connection strings with credentials
# =============================================================================
header "Rule 4: Scanning for database connection strings..."

if echo "$ALL_FILES" | xargs grep -lE 'postgresql://[^/\s]+:[^@\s]+@|mysql://[^/\s]+:[^@\s]+@|mongodb\+srv?://[^/\s]+:[^@\s]+@' 2>/dev/null | grep -q .; then
  error "Database connection string with embedded credentials detected"
else
  ok "No database connection strings with credentials found"
fi

# =============================================================================
# RULE 5 — Private keys
# =============================================================================
header "Rule 5: Scanning for private keys..."

if echo "$ALL_FILES" | xargs grep -lE '-----BEGIN (RSA |EC |DSA |OPENSSH )?PRIVATE KEY-----' 2>/dev/null | grep -q .; then
  error "Private key block detected"
else
  ok "No private keys found"
fi

# =============================================================================
# RULE 6 — JWT tokens
# =============================================================================
header "Rule 6: Scanning for JWT tokens..."

if echo "$ALL_FILES" | xargs grep -lE 'eyJ[A-Za-z0-9+/=]{20,}\.[A-Za-z0-9+/=]{20,}\.[A-Za-z0-9+/=_-]{20,}' 2>/dev/null | grep -q .; then
  error "JWT token detected"
else
  ok "No JWT tokens found"
fi

# =============================================================================
# RULE 7 — Hardcoded passwords / secrets
# =============================================================================
header "Rule 7: Scanning for hardcoded passwords..."

if echo "$ALL_FILES" | xargs grep -lEi '(password|passwd|pwd)\s*[:=]\s*["\x27][^"\x27\s]{4,}["\x27]' 2>/dev/null | grep -q .; then
  error "Hardcoded password value detected"
elif echo "$ALL_FILES" | xargs grep -lEi '(secret_key|api_key|auth_token)\s*[:=]\s*["\x27][^"\x27\s]{8,}["\x27]' 2>/dev/null | grep -q .; then
  error "Hardcoded secret key value detected"
else
  ok "No hardcoded passwords or secrets found"
fi

# =============================================================================
# RULE 8 — Internal infrastructure details
# =============================================================================
header "Rule 8: Scanning for internal infrastructure details..."

if echo "$ALL_FILES" | xargs grep -lE 'tenant_[a-z0-9_]{15,}' 2>/dev/null | grep -q .; then
  error "Internal tenant schema name detected (e.g. tenant_org_...)"
elif echo "$ALL_FILES" | xargs grep -lE 'gpuai-lab-(web|db|redis|frontend|worker|celery|beat)' 2>/dev/null | grep -q .; then
  error "Internal Docker container name detected"
elif echo "$ALL_FILES" | xargs grep -lE '192\.168\.[0-9]{1,3}\.[0-9]{1,3}|10\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' 2>/dev/null | grep -q .; then
  error "Internal IP address detected"
elif echo "$ALL_FILES" | xargs grep -lE '[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}' 2>/dev/null | grep -q .; then
  error "Raw UUID detected — internal IDs must not appear in public content"
else
  ok "No internal infrastructure details found"
fi

# =============================================================================
# RULE 9 — Internal API endpoint structure
# =============================================================================
header "Rule 9: Scanning for internal API endpoint exposure..."

if echo "$ALL_FILES" | xargs grep -lE '@(router|app)\.(get|post|put|delete|patch)\s*\(' 2>/dev/null | grep -q .; then
  error "FastAPI route decorator found — do not expose internal API structure"
elif echo "$ALL_FILES" | xargs grep -lE 'Column\((String|Integer|Boolean|UUID|DateTime|ForeignKey)' 2>/dev/null | grep -q .; then
  error "SQLAlchemy column definition found — do not expose internal database schema"
else
  ok "No internal API/schema structure found"
fi

# =============================================================================
# RESULT
# =============================================================================
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ "$FAIL" = "1" ]; then
  echo -e "${RED}${BOLD}🚨 COMMIT BLOCKED — Sensitive content detected!${RESET}"
  echo -e "${RED}Fix the issues above before committing.${RESET}"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  exit 1
elif [ "$WARN" = "1" ]; then
  echo -e "${YELLOW}${BOLD}⚠️  Passed with warnings — review before pushing${RESET}"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  exit 0
else
  echo -e "${GREEN}${BOLD}✅ All checks passed — safe to publish${RESET}"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  exit 0
fi
