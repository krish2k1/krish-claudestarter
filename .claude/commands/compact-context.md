---
description: Compress recent activity into context/ summaries to reduce future session token usage
argument-hint: (no args, or PHASE-NNN to focus on a specific phase)
---

# /compact-context

Invokes the `context-curator` subagent to fold recent activity into the curated `context/` directory. Run after every phase, after every deploy, and any time per-session token usage feels too high.

## What you (Claude) should do

1. **Identify what's recent.** Read `logs/sessions.jsonl` since the last `compact-context` event. If the argument names a phase, scope to that phase.

2. **Spawn the `context-curator` subagent.** Pass it:
   - The list of new artifacts (specs, plans, decisions, builds, qa, uat, deploys)
   - Pointers to current context files
   - The git diff since last compaction (high level — `git log --stat`)

3. **The curator** decides what to update across:
   - `context/project-charter.md` (rare)
   - `context/domain-glossary.md` (additions)
   - `context/tech-profile.md` (when a new convention has emerged)
   - `context/architecture-snapshot.md` (when shape changed)
   - `context/patterns/<pattern>.md` (extract repeated patterns)
   - `context/summaries/PHASE-NNN-summary.md` (one per completed phase)
   - `context/INDEX.md` (table of contents)

4. **Append a `context_compacted` event** to `logs/sessions.jsonl` with: which files updated, which patterns extracted, estimated token savings for future sessions.

5. **Report back** with: list of files updated, list of new patterns, estimated tokens saved per future session.

## Notes

- Compaction is append-and-summarise, not rewrite-and-delete. The underlying artifacts stay where they are; the context files become entry points that point at them.
- Token savings come from: future sessions reading a 300-token phase summary instead of a 4000-token PLAN, a 50-token pattern reference instead of re-deriving from 200 lines of code, a 1-line glossary entry instead of inferring domain terms.
- If compaction would shrink context files below a quality threshold, push back. The goal is *useful* context, not *small* context.
