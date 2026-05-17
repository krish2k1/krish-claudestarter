---
description: Break a technical spec into a phased, sequenced implementation plan (Stage 4)
argument-hint: TSPEC-NNN
---

# /plan

Produces an executable plan from an approved technical spec.

## What you (Claude) should do

1. **Read `specs/technical/TSPEC-NNN.md`.** Status must be `approved` or `sealed`.

2. **Spawn the `planner` subagent.** Pass it:
   - The TSPEC
   - The product spec it implements
   - Relevant ADRs
   - `context/tech-profile.md`

3. **Review the plan with the user**, focusing on:
   - Is the phase boundary sensible? Each phase should be independently mergeable.
   - Are tasks small enough? A task should be ≤30 minutes of human-equivalent work.
   - Are dependencies and parallelisable tasks correctly marked?
   - Does each task have a real acceptance check (not "looks good")?
   - Are tests separate tasks, not "and add tests"?

4. **Save** as `plans/PLAN-NNN.md` (`status: draft` → `approved` on user OK). Update `plans/INDEX.md`. Seal the TSPEC.

5. **Report back** with PLAN-id, phase count, task count, estimated total context tokens for `/build`, and recommended next: either `/build PLAN-NNN` for full execution or `/build PLAN-NNN --phase 1` to walk phase-by-phase.

## Notes

- If the planner produces a plan with one giant 20-task phase, push back. Either the work genuinely doesn't decompose (rare — usually means the TSPEC was too coarse) or the planner was lazy.
- Plans are mutable until sealed. They are sealed when `/build` reports the plan complete and QA passes.
