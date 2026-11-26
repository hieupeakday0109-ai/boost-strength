#!/usr/bin/env bash
# ============================================================
# 🛡️ AI Power Boost — Health Check
# Kiểm tra AI config có đầy đủ và đúng format không
# ============================================================

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

SCORE=0
TOTAL=0

check() {
  local desc="$1"
  local condition="$2"
  ((TOTAL++))
  if eval "$condition" 2>/dev/null; then
    echo -e "  ✅ ${desc}"
    ((SCORE++))
  else
    echo -e "  ❌ ${desc}"
  fi
}

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   🛡️  AI Power Boost — Health Check      ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# --- Provider Configs ---
echo -e "${BLUE}🤖 AI Provider Configs${NC}"
check "Gemini rules"      "[ -f .gemini/rules/RULES.md ]"
check "Claude rules"      "[ -f .claude/CLAUDE.md ]"
check "Cursor rules"      "[ -f .cursor/rules/rules.md ]"
check "Copilot rules"     "[ -f .github/copilot-instructions.md ]"
check "Windsurf rules"    "[ -f .windsurf/rules/rules.md ]"
check "Cody config"       "[ -f .sourcegraph/cody.json ]"

# --- Documentation ---
echo ""
echo -e "${BLUE}📐 Architecture & Context${NC}"
check "Architecture doc"  "[ -f docs/ARCHITECTURE.md ] && [ -s docs/ARCHITECTURE.md ]"
check "Conventions doc"   "[ -f docs/CONVENTIONS.md ] && [ -s docs/CONVENTIONS.md ]"
check "Decision log"      "[ -f docs/DECISIONS.md ] && [ -s docs/DECISIONS.md ]"
check "Glossary"          "[ -f docs/GLOSSARY.md ] && [ -s docs/GLOSSARY.md ]"
check "API map"           "[ -f docs/API-MAP.md ] && [ -s docs/API-MAP.md ]"

# --- Memory System ---
echo ""
echo -e "${BLUE}💾 Memory System${NC}"
check "Learnings log"     "[ -f memory/learnings.md ]"
check "Mistakes log"      "[ -f memory/mistakes.md ]"
check "Patterns library"  "[ -f memory/patterns.md ]"
check "Decisions log"     "[ -f memory/decisions.md ]"
check "User preferences"  "[ -f memory/user-prefs.md ]"

# --- Templates ---
echo ""
echo -e "${BLUE}📝 Templates${NC}"
check "Feature template"  "[ -f templates/feature.md ]"
check "Bug report"        "[ -f templates/bug-report.md ]"
check "ADR template"      "[ -f templates/adr.md ]"

# --- Content Quality ---
echo ""
echo -e "${BLUE}📊 Content Quality${NC}"
check "Architecture has tech stack"  "grep -qi 'tech stack\|technology' docs/ARCHITECTURE.md"
check "Conventions has naming"       "grep -qi 'naming\|convention' docs/CONVENTIONS.md"
check "Memory has entries"           "[ \$(wc -l < memory/learnings.md) -gt 10 ]"

# --- Score ---
echo ""
echo -e "${BLUE}══════════════════════════════════════════${NC}"
PERCENT=$((SCORE * 100 / TOTAL))

if [ $PERCENT -eq 100 ]; then
  echo -e "${GREEN}🏆 Score: ${SCORE}/${TOTAL} (${PERCENT}%) — PERFECT!${NC}"
  echo "AI assistants đang hoạt động ở 100% sức mạnh! 🚀"
elif [ $PERCENT -ge 80 ]; then
  echo -e "${GREEN}✅ Score: ${SCORE}/${TOTAL} (${PERCENT}%) — GREAT${NC}"
  echo "Gần hoàn hảo! Hoàn thiện các mục còn thiếu để đạt 100%."
elif [ $PERCENT -ge 50 ]; then
  echo -e "${YELLOW}⚠️ Score: ${SCORE}/${TOTAL} (${PERCENT}%) — NEEDS WORK${NC}"
  echo "AI đang hoạt động ở ~${PERCENT}% sức mạnh. Hãy bổ sung các mục còn thiếu."
else
  echo -e "${RED}❌ Score: ${SCORE}/${TOTAL} (${PERCENT}%) — INCOMPLETE${NC}"
  echo "AI chưa được cấu hình đủ. Chạy 'bash scripts/setup.sh' trước."
fi
echo ""
