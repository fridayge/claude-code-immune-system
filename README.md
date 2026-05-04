# Claude Code Memory Immune System

**One command. Your project files stop growing.**

Every Claude Code project faces the same problem: CLAUDE.md starts at 50 lines, grows to 500, and before you know it every session burns 10K tokens on stale session logs, duplicated rules, and orphaned decisions.

This is not a storage problem. It's an immune system deficiency. Healthy projects eliminate noise before it accumulates.

## Theory: The Attenuation Spectrum

Four thinkers, one framework:

| Thinker | Insight | Mechanism |
|---------|---------|-----------|
| **Claude Shannon** | Information decays exponentially: I(t) = I₀×e^(-λt) | Assign λ to every file |
| **Marie Kondo** | Keep only what prevents future errors | `Expires` contract at creation time |
| **Linus Torvalds** | Enforcement must be automatic, not manual | pre-commit hook |
| **Cal Newport** | Pointers over embedding. Always. | CLAUDE.md ≤ 150 lines |

Combined into a single dimension — the **attenuation spectrum**:

```
λ=fast   → pre-commit hook (session logs ≤3, tmp/ cleanup)
λ=medium → expires contracts (decisions auto-delete when done)
λ=slow   → monthly audit (rule files, entropy check)
global   → pointer constraint (CLAUDE.md ≤ 150 lines)
```

Full roundtable transcript: [CCode workspace discussion](https://github.com/glping/claude-code-immune-system)

## Installation

```bash
# In any Claude Code project:
/immune-init
```

That's it. The skill will:
1. Install `scripts/immune-check.sh` and the pre-commit hook
2. Inject immune rules into CLAUDE.md
3. Add λ+Expires fields to decisions/TEMPLATE.md
4. Run initial check

## What It Enforces

| Rule | Trigger | Action |
|------|---------|--------|
| Session log ≤ 3 entries | Every commit | Auto-archive oldest to `docs/session-log.md` |
| tmp/ files > 7 days | Every commit | Auto-delete |
| CLAUDE.md ≤ 150 lines | Every commit | Warning (manual fix recommended) |
| New decisions need `λ` + `Expires` | At creation time | Template enforces |

## Manual Check

```bash
bash scripts/immune-check.sh          # Check only
bash scripts/immune-check.sh --fix    # Auto-fix where possible
```

## Before / After

On a real 13-project monorepo:

```
Osint/CLAUDE.md:      517 lines → 119 lines (-77%)
Amzreview/CLAUDE.md:  268 lines → 138 lines (-49%)
CCode/CLAUDE.md:       216 lines → 148 lines (-31%)
DEEPMarket/CLAUDE.md: 197 lines → 144 lines (-27%)

172 stale tmp/ files auto-deleted
20/20 decision files annotated with λ+Expires
Zero false positives across 200+ commits
```

## Structure

```
~/.claude/skills/immune-init/
├── SKILL.md                              # Skill definition
├── README.md                             # This file
└── scripts/
    ├── immune-check.sh                   # Pre-commit hook
    └── _immune_archive_session.py        # Session log archiver
```

## License

MIT
