---
description: Show the current state of all in-flight artifacts
argument-hint: (no args)
---

# /status

Reads the index files and reports the state of work-in-flight across all stages. Use at the start of a session to orient.

## What you (Claude) should do

1. **Read in parallel:**
   - `requirements/INDEX.md`
   - `specs/INDEX.md`
   - `decisions/INDEX.md`
   - `plans/INDEX.md`
   - `qa/INDEX.md`
   - `uat/INDEX.md`
   - `deployment/INDEX.md`

2. **For each, list entries whose status is not terminal.** Terminal statuses:
   - requirements: `superseded`
   - specs: `sealed` or `superseded`
   - decisions: `superseded`
   - plans: `complete` or `sealed`
   - qa: `passed`
   - uat: `signed` or `rejected`
   - deployment: `complete` or `rolled-back`

3. **Render a table** grouped by stage:

   ```
   ## In flight

   Stage 1 (intake)
     - REQ-014 — "Add tournament archive" (refined, awaiting /spec)

   Stage 2 (spec)
     - SPEC-009 — "Bracket regeneration" (draft, 2 open questions)

   Stage 5 (build)
     - PLAN-007 — "Match scoring v2" (in-progress, phase 2/4, task 2.3 next)

   ...

   ## Recently complete (last 5)
     - REL-003 ...
   ```

4. **Surface anything blocked.** A requirement with stale open questions, a spec awaiting approval, a plan paused on a stop condition, a UAT awaiting stakeholder — call them out under `## Blocked`.

5. **Suggest the next reasonable action.** Look at what's furthest along — that's usually the right thing to push forward — and recommend the slash command.

## Notes

- This is read-only. Don't change anything. Don't fix INDEX files even if you find them stale; suggest the user run a refresh.
- Keep the output short. The point is orientation, not exhaustive listing.
