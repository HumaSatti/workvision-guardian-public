#!/usr/bin/env bash
# =============================================================================
# Install pre-commit hook for the public repo safety checks
# Run once:  bash scripts/install-git-hooks.sh
# =============================================================================

set -euo pipefail

REPO_ROOT=$(git rev-parse --show-toplevel)
HOOK_FILE="$REPO_ROOT/.git/hooks/pre-commit"
SCRIPT_PATH="$REPO_ROOT/scripts/check-safe-to-publish.sh"

echo "Installing pre-commit safety hook..."

cat > "$HOOK_FILE" << 'HOOK'
#!/usr/bin/env bash
# Pre-commit: run safety check before every commit to this public repo
SCRIPT="$(git rev-parse --show-toplevel)/scripts/check-safe-to-publish.sh"
if [ -f "$SCRIPT" ]; then
  bash "$SCRIPT"
else
  echo "⚠️  Safety check script not found: $SCRIPT"
  exit 1
fi
HOOK

chmod +x "$HOOK_FILE"
chmod +x "$SCRIPT_PATH"

echo "✅ Pre-commit hook installed at: $HOOK_FILE"
echo "   Every 'git commit' will now run the safety check automatically."
echo ""
echo "To test it manually:"
echo "   bash scripts/check-safe-to-publish.sh"
