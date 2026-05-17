# context/

This directory is the **curated, persistent project memory**. It is the single most important folder for keeping per-session Claude token usage flat as the project grows.

## Why this matters

Without `context/`, every Claude session that needs to know "what kind of product is this?" or "what's our auth setup?" re-derives the answer by reading code, git log, and prior PRs. That re-derivation costs thousands of tokens per session and is unreliable.

With `context/`, those answers are written once, curated by the `context-curator` agent, and read in ≤2000 tokens at session start.

## Files

| File | Purpose | Update cadence |
|---|---|---|
| `project-charter.md` | Vision, users, constraints, non-goals | Rare — only when product direction shifts |
| `domain-glossary.md` | Domain terms with project-specific meanings | Append on each `/intake` that introduces a term |
| `tech-profile.md` | Stack, conventions, banned patterns | When a convention emerges from a build |
| `architecture-snapshot.md` | Current system shape (diagram + paragraphs) | When a phase changes architecture meaningfully |
| `patterns/` | One file per reusable code pattern | When `context-curator` detects a pattern in 3+ files |
| `summaries/` | One file per completed phase, ≤300 tokens | After each phase via `/compact-context` |
| `INDEX.md` | Table of contents | Auto-maintained by `context-curator` |

## Rules

1. **No duplication.** A fact lives in one file. Other files reference it.
2. **Append over rewrite.** Preserve history where possible.
3. **Prune what's stale.** Patterns that were refactored away get removed. Glossary terms that haven't been used in 6 months get marked `deprecated`, not deleted.
4. **Don't grow unboundedly.** If a file passes 500 lines, compress.
5. **Curated, not raw.** The `context-curator` agent is the canonical writer. Other agents propose edits via the curator.

## How to read this directory

A fresh Claude session should read:
1. `project-charter.md`
2. `domain-glossary.md`
3. `tech-profile.md`
4. `architecture-snapshot.md`
5. Skim `INDEX.md` for the rest

Total: ~1000-2000 tokens. That's the budget. If it exceeds, the curator has failed.
