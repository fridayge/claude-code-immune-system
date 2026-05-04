#!/usr/bin/env python3
"""归档 CLAUDE.md 中超过 3 条的 Session 记录。"""
import re, sys
from pathlib import Path

f = Path(sys.argv[1])
proj = sys.argv[2] if len(sys.argv) > 2 else f.parent.name
log = Path(sys.argv[3]) if len(sys.argv) > 3 else Path(f.parent.parent) / "docs" / "session-log.md"
limit = 3

text = f.read_text()
blocks = re.split(r'(?=^### (?:Session |\d{4}-\d{2}-\d{2}))', text, flags=re.MULTILINE)
header = blocks[0]
sessions = [b for b in blocks[1:] if re.match(r'### (?:Session |\d{4}-\d{2}-\d{2})', b)]

if len(sessions) <= limit:
    print(f"  ✓ {proj}: {len(sessions)} entries (OK)")
    sys.exit(0)

keep = sessions[-limit:]
archive = sessions[:-limit]
f.write_text(header + ''.join(keep))

log.parent.mkdir(parents=True, exist_ok=True)
with open(log, 'a') as af:
    af.write(f"\n## {proj} — auto-archived {len(archive)} entries\n")
    af.write(''.join(archive))

print(f"  ✂ {proj}: {len(archive)} archived → {len(keep)} kept")
