# Context compaction

The core insight behind the `context/` directory: a future session shouldn't have to re-derive what we already know. Compaction is the discipline of converting recent activity into the smallest faithful representation that future sessions can act on.

## The compaction hierarchy (smallest → biggest)

1. **ID reference** — "see DEC-007" (5 tokens). Used when the reader probably already knows the decision and just needs the pointer.
2. **Glossary entry** — one-line definition (10-30 tokens).
3. **Pattern reference** — link to `context/patterns/<name>.md` (10 tokens) which itself is ≤500 tokens.
4. **Phase summary** — `context/summaries/PHASE-NNN-summary.md` (300 tokens). Compresses a build cycle.
5. **Architecture snapshot delta** — a row added to the change-log table (50 tokens) plus a paragraph if material.
6. **Full artifact (SPEC, PLAN, etc.)** — read only on demand. The framework is built so this rarely happens for old work.

A reader who needs context should reach for the smallest level that answers their question and stop.

## When to compact

| Trigger | What to do |
|---|---|
| Phase completes (during `/build`) | Run `/compact-context` — produces a phase summary |
| Deploy completes (`/deploy`) | `/compact-context` + retro |
| Glossary term used in 2+ refined REQs | Add the term to `context/domain-glossary.md` |
| Same code pattern in 3+ files | Extract to `context/patterns/<name>.md` |
| Architecture shape changes | Update `context/architecture-snapshot.md` + log the change |
| User notices Claude re-deriving something | Manual `/compact-context` and add what was missing |

## The compaction loss budget

Every compaction loses information. The discipline is to lose the *right* information.

**Keep:**
- Decisions and their rationale (cite the ADR)
- Edge cases that surprised the team
- Patterns that proved reusable
- Glossary additions
- Architectural deltas

**Drop:**
- Per-task implementation details (the code is the source of truth)
- Step-by-step debugging narratives (preserve outcomes, drop the journey)
- Conversation phatic content ("OK let's do this", "great, moving on")
- Restated requirements (point at REQ-NNN)

## The 2000-token rule

A fresh Claude session that needs to onboard to act on adjacent work should be able to do so in ≤2000 input tokens of curated context (CLAUDE.md + 4 main context files + 1-2 most-relevant summaries). If it can't, compaction is failing — either the curator isn't running, or the summaries are bloated.

## How to detect failing compaction

Symptoms:

- Per-session token usage trending *up* over the project's life (should trend down)
- Claude in fresh sessions asking "what's the auth approach?" when `tech-profile.md` doesn't mention it
- Two sessions both re-deriving the same pattern from the same files
- `context/summaries/` is empty while `plans/` has 20 entries

Fix: tighten the `context-curator` agent's checklist; add the trigger to its triggers list.

## Cross-reference

- [prompt-caching.md](prompt-caching.md) — compaction shrinks the cached prefix; both compose.
- [reference-by-id.md](reference-by-id.md) — IDs are how compaction stays useful across artifacts.
