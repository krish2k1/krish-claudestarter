---
description: Execute an approved plan (Stage 5)
argument-hint: PLAN-NNN [--phase N] [--task X.Y]
---

# /build

Executes an approved plan via the `implementer` subagent. Commits per task. Stops and escalates if reality contradicts the plan.

## What you (Claude) should do

1. **Read `plans/PLAN-NNN.md`.** Status must be `approved`. If a phase or task scope was given, narrow accordingly.

2. **Create or open the build log** at `logs/builds/BUILD-NNN.md`. Append a header for this build session.

3. **For each task in scope, in dependency order:**

   a. **Spawn an `implementer` subagent** with just the task description, its predecessor outputs, and `context/tech-profile.md`. Don't dump the whole plan.

   b. **If the task is marked parallelisable with siblings**, dispatch multiple implementer agents in one batch.

   c. **Implementer reports back** with: files changed, tests added, acceptance check result, commit hash.

   d. **If implementer reports a stop condition** (plan-vs-reality mismatch, new decision needed, security-sensitive surprise): pause, surface to the user, do not proceed. Likely outcomes: revise the plan (`/plan` again with the same TSPEC, produce PLAN-NNN-r2) or run `/decision` and update the TSPEC.

   e. **Update the plan** to check off the task (`[x]`).

   f. **Append a task event** to `logs/builds/BUILD-NNN.md`.

4. **At phase boundary**, run `/compact-context` to summarise the phase. This is non-optional — it's how token usage stays flat.

5. **When the whole plan is complete**, mark `plans/PLAN-NNN.md` `status: complete`, then update `logs/builds/BUILD-NNN.md` with a build summary.

6. **Report back** with: BUILD-id, commits added, tests added, time spent, and recommended next command: `/qa BUILD-NNN`.

## Notes

- **Do not skip the per-task commit.** One task per commit is what makes the audit trail valuable.
- **Do not skip the per-phase compaction.** If you do, the next phase starts with bloated context.
- The `implementer` is intentionally narrow. Don't give it permission to architect; if it would have to, it should stop and ask.
