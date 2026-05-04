#!/usr/bin/env bash
# Claude Code 记忆免疫系统 — pre-commit 检查
# 用法: bash scripts/immune-check.sh [--fix]
# 安装: ln -sf ../../scripts/immune-check.sh .git/hooks/pre-commit

set -euo pipefail
MODE="${1:---check}"
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
ISSUES=0
TMP_ARCHIVE="$ROOT/docs/session-log.md"

echo "=== 记忆免疫系统 $(date +%Y-%m-%d) ==="

# ─── λ=fast: Session 日志上限（每文件 ≤3 条）───
echo ""
echo "[λ=fast] Session 日志条目数 (上限 3)..."
for f in "$ROOT"/*/CLAUDE.md "$ROOT"/CLAUDE.md; do
    [ -f "$f" ] || continue
    proj=$(basename "$(dirname "$f")" 2>/dev/null || echo "ROOT")
    count=$(grep -cE '^### (Session|[0-9]{4}-[0-9]{2}-[0-9]{2})' "$f" 2>/dev/null) || count=0
    count=$(echo "$count" | tr -d '[:space:]')
    [ -z "$count" ] && count=0
    if [ "$count" -gt 3 ] 2>/dev/null; then
        echo "  ⚠️  $proj/CLAUDE.md: $count entries"
        if [ "$MODE" = "--fix" ]; then
            python3 "$ROOT/scripts/_immune_archive_session.py" "$f" "$proj" "$TMP_ARCHIVE"
        fi
        ISSUES=$((ISSUES + 1))
    fi
done

# ─── λ=fast: tmp/ 过期清理（7 天）───
echo ""
echo "[λ=fast] tmp/ 过期文件 (7 天)..."
tmp_count=$(find "$ROOT" -path "*/tmp/*" -type f -mtime +7 2>/dev/null | wc -l | tr -d '[:space:]')
[ -z "$tmp_count" ] && tmp_count=0
if [ "$tmp_count" -gt 0 ]; then
    echo "  ⚠️  $tmp_count 个文件"
    if [ "$MODE" = "--fix" ]; then
        find "$ROOT" -path "*/tmp/*" -type f -mtime +7 -delete
        echo "  → 已删除"
    fi
    ISSUES=$((ISSUES + 1))
fi

# ─── 全局: CLAUDE.md 大小检查（≤150 行）───
echo ""
echo "[全局] CLAUDE.md 大小检查 (≤150 行)..."
for f in "$ROOT"/*/CLAUDE.md "$ROOT"/CLAUDE.md; do
    [ -f "$f" ] || continue
    proj=$(basename "$(dirname "$f")" 2>/dev/null || echo "ROOT")
    lines=$(wc -l < "$f" | tr -d '[:space:]')
    if [ "$lines" -gt 150 ]; then
        echo "  ⚠️  $proj/CLAUDE.md: $lines 行（建议将细节移到子文件，CLAUDE.md 只留指针）"
        ISSUES=$((ISSUES + 1))
    fi
done

# ─── 结果 ───
echo ""
if [ "$ISSUES" -eq 0 ]; then
    echo "✅ 通过"
    exit 0
else
    echo "⚠️  $ISSUES 项。运行 'bash scripts/immune-check.sh --fix' 修复可自动处理项。"
    exit 0  # pre-commit 不阻塞，只警告
fi
