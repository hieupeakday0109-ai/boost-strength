#!/usr/bin/env bash
# ============================================================
# 🚀 AI Power Boost — Setup Script
# Kiểm tra và thiết lập cấu hình AI cho project
# ============================================================

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color
CHECK="✅"
WARN="⚠️"
CROSS="❌"

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   🚀 AI Power Boost — Setup              ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# --- Kiểm tra thư mục ---
echo -e "${BLUE}📂 Checking directory structure...${NC}"

DIRS=(
  ".gemini/rules"
  ".claude"
  ".cursor/rules"
  ".github"
  ".windsurf/rules"
  ".sourcegraph"
  "docs"
  "memory"
  "templates"
  "scripts"
)

for dir in "${DIRS[@]}"; do
  if [ -d "$dir" ]; then
    echo -e "  ${CHECK} ${dir}/"
  else
    echo -e "  ${CROSS} ${dir}/ — ${RED}MISSING${NC}"
    mkdir -p "$dir"
    echo -e "      └─ ${GREEN}Created${NC}"
  fi
done

# --- Kiểm tra files cốt lõi ---
echo ""
echo -e "${BLUE}📄 Checking core files...${NC}"

FILES=(
  "docs/ARCHITECTURE.md:Architecture blueprint"
  "docs/CONVENTIONS.md:Coding standards"
  "docs/DECISIONS.md:Decision log"
  "docs/GLOSSARY.md:Domain terminology"
  "docs/API-MAP.md:API reference"
  "memory/learnings.md:AI learnings"
  "memory/mistakes.md:Mistake log"
  "memory/patterns.md:Proven patterns"
  "memory/decisions.md:Agreed decisions"
  "memory/user-prefs.md:User preferences"
  ".gemini/rules/RULES.md:Gemini rules"
  ".claude/CLAUDE.md:Claude rules"
  ".cursor/rules/rules.md:Cursor rules"
  ".github/copilot-instructions.md:Copilot rules"
)

MISSING_COUNT=0
for entry in "${FILES[@]}"; do
  IFS=':' read -r file desc <<< "$entry"
  if [ -f "$file" ]; then
    echo -e "  ${CHECK} ${file} — ${desc}"
  else
    echo -e "  ${CROSS} ${file} — ${RED}${desc} MISSING${NC}"
    ((MISSING_COUNT++))
  fi
done

# --- Kiểm tra .gitignore ---
echo ""
echo -e "${BLUE}🔒 Checking .gitignore...${NC}"

if [ -f ".gitignore" ]; then
  # Đảm bảo memory không bị ignore
  if grep -q "memory/" .gitignore 2>/dev/null; then
    echo -e "  ${WARN} memory/ is in .gitignore — AI memory sẽ không được lưu!"
    echo -e "      └─ Gỡ 'memory/' khỏi .gitignore nếu muốn persist AI memory"
  else
    echo -e "  ${CHECK} memory/ sẽ được commit (AI nhớ qua sessions)"
  fi
else
  echo -e "  ${WARN} No .gitignore found"
fi

# --- Tóm tắt ---
echo ""
echo -e "${BLUE}══════════════════════════════════════════${NC}"
if [ $MISSING_COUNT -eq 0 ]; then
  echo -e "${GREEN}${CHECK} AI Power Boost — FULLY CONFIGURED${NC}"
  echo ""
  echo "Tất cả AI assistants đã sẵn sàng hoạt động ở 100% sức mạnh!"
else
  echo -e "${YELLOW}${WARN} AI Power Boost — ${MISSING_COUNT} files missing${NC}"
  echo ""
  echo "Hãy tạo các file còn thiếu để AI đạt hiệu suất tối đa."
fi

echo ""
echo -e "${BLUE}📊 Supported Providers:${NC}"
echo "  🤖 Gemini / Antigravity  ← .gemini/rules/"
echo "  🟣 Claude Code           ← .claude/CLAUDE.md"
echo "  🔵 Cursor                ← .cursor/rules/"
echo "  🐙 GitHub Copilot        ← .github/copilot-instructions.md"
echo "  🌊 Windsurf              ← .windsurf/rules/"
echo "  🔴 Sourcegraph Cody      ← .sourcegraph/cody.json"
echo ""
echo -e "${GREEN}Done! 🚀${NC}"
