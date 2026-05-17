---
description: Scan recent activity and recommend which optimisers/ techniques to apply
argument-hint: (no args)
---

# /optimise

Analyses recent activity and recommends specific token / quality optimisations from `optimisers/`. Use when per-session usage feels high, when artifacts feel sloppy, or once a week as hygiene.

## What you (Claude) should do

1. **Gather signals** in parallel:
   - Tail `logs/sessions.jsonl` (last ~500 events)
   - Read `context/INDEX.md` and check sizes of context files
   - Read the latest 2-3 entries in each artifact INDEX
   - `git log --stat -n 20` for recent code activity
   - Check `.claude/agents/` for agents missing `token_budget` or `cache_priority`

2. **Score the project against each optimiser** in `optimisers/INDEX.md`. For each, decide:
   - **Adopted well** — evidence it's in active use
   - **Adopted partially** — declared but not enforced
   - **Not adopted** — opportunity
   - **N/A** — doesn't fit this project

3. **Produce a recommendation table** in the conversation. Format:

   | # | Optimiser | Status | Priority | Specific change |
   |---|---|---|---|---|
   | 2 | Caveman prompting | partial | high | The /build dispatch prompt at .claude/commands/build.md isn't caveman-styled. Switch it for ~50% prompt-token savings on per-task dispatch. |
   | 5 | Context compaction | not adopted | critical | No phase summaries in context/summaries/ despite 4 completed plans. Run /compact-context now. |
   | ... | | | | |

4. **Quantify when possible.** "~50% prompt-token savings on per-task dispatch" beats "would save tokens".

5. **Offer to apply changes.** For each high-priority recommendation, ask the user (one AskUserQuestion per ~3 recommendations) whether to apply now. Apply approved ones; defer others to a TODO list at the end.

6. **Append an `optimise_scan` event** to `logs/sessions.jsonl` with the date and the count of adopted/partial/not-adopted scores.

## Boundaries

- **Don't apply silently.** Every change requires user approval. Optimisation that breaks discipline elsewhere is a net loss.
- **Don't recommend optimisers that don't fit.** A 2-person internal tool doesn't need audit-style outputs.
- **Don't pad the recommendation list to look thorough.** 3 high-leverage changes beat 12 lukewarm ones.

## What "good" looks like after running

- Per-session input tokens drop ≥20% on the next 3 comparable sessions
- Cache read ratio rises (see [prompt-caching.md](../../optimisers/prompt-caching.md) for how to measure)
- Artifacts feel tighter without losing necessary content

If you don't see those, the recommendations were wrong — re-run and rethink.
