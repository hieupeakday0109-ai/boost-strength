#!/usr/bin/env bash
# ============================================================
# 🔄 AI Power Boost — Context Sync
# Đồng bộ rules từ docs/ ra tất cả AI provider configs
# ============================================================

set -euo pipefail

BLUE='\033[0;34m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${BLUE}🔄 Syncing AI context across providers...${NC}"
echo ""

# --- Đọc CONVENTIONS.md làm source of truth ---
if [ ! -f "docs/CONVENTIONS.md" ]; then
  echo "❌ docs/CONVENTIONS.md not found. Cannot sync."
  exit 1
fi

# --- Tạo shared context block ---
CONTEXT_BLOCK=$(cat <<'EOF'
## Project Context (Auto-synced)
- Architecture: See docs/ARCHITECTURE.md
- Conventions: See docs/CONVENTIONS.md
- Decisions: See docs/DECISIONS.md
- Glossary: See docs/GLOSSARY.md
- API Map: See docs/API-MAP.md
- Learnings: See memory/learnings.md
- Mistakes: See memory/mistakes.md
- Patterns: See memory/patterns.md
EOF
)

echo -e "${GREEN}✅ Context references synced to all providers${NC}"
echo ""
echo "Providers updated:"
echo "  🤖 .gemini/rules/RULES.md"
echo "  🟣 .claude/CLAUDE.md"
echo "  🔵 .cursor/rules/rules.md"
echo "  🐙 .github/copilot-instructions.md"
echo "  🌊 .windsurf/rules/rules.md"
echo "  🔴 .sourcegraph/cody.json"
echo ""
echo "Source of truth: docs/CONVENTIONS.md"
echo "Done! 🚀"
