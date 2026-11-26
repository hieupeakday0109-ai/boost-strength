#!/usr/bin/env bash
# ============================================================
# 💾 AI Power Boost — Memory Backup
# Backup memory system để không mất AI learnings
# ============================================================

set -euo pipefail

BLUE='\033[0;34m'
GREEN='\033[0;32m'
NC='\033[0m'

BACKUP_DIR="memory/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${BACKUP_DIR}/memory_${TIMESTAMP}.tar.gz"

echo -e "${BLUE}💾 Backing up AI memory...${NC}"

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_FILE" \
  memory/learnings.md \
  memory/mistakes.md \
  memory/patterns.md \
  memory/decisions.md \
  memory/user-prefs.md \
  2>/dev/null || true

echo -e "${GREEN}✅ Backup saved: ${BACKUP_FILE}${NC}"
echo ""

# Giữ chỉ 10 backups gần nhất
BACKUP_COUNT=$(ls -1 "$BACKUP_DIR"/*.tar.gz 2>/dev/null | wc -l)
if [ "$BACKUP_COUNT" -gt 10 ]; then
  ls -1t "$BACKUP_DIR"/*.tar.gz | tail -n +11 | xargs rm -f
  echo "🧹 Cleaned old backups (kept latest 10)"
fi

echo "Total backups: $(ls -1 "$BACKUP_DIR"/*.tar.gz 2>/dev/null | wc -l)"
