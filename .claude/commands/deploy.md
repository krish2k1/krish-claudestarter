---
description: Plan and execute a deployment of a UAT-signed feature (Stage 8)
argument-hint: UAT-NNN
---

# /deploy

Runs `deployment-engineer` to deploy a UAT-signed (or conditionally signed) feature.

## What you (Claude) should do

1. **Read `uat/feedback/UAT-NNN.md`.** Status must be `signed` or `conditional`. If `conditional`, surface the conditions to the user and confirm they're accepted for this deploy.

2. **Spawn the `deployment-engineer` subagent.** Pass it:
   - The UAT report
   - SPEC, TSPEC, PLAN (for cross-phase concerns, flag plans, migration ordering)
   - `deployment/environments.md`
   - Prior runbooks for related areas

3. **Engineer drafts a runbook** at `deployment/runbooks/RUN-NNN.md`. Show it to the user for explicit go/no-go before any production action.

4. **On user GO**, the engineer executes step by step. For any step requiring elevated permissions or external systems (CI deploys, DB migrations, DNS changes), the engineer **pauses and asks the user to execute** the named command, and waits for confirmation.

5. **Post-deploy verification** runs per the runbook. If verification fails, execute the rollback plan immediately — do not "investigate first."

6. **Engineer writes the release note** at `deployment/release-notes/REL-NNN.md` and updates `deployment/INDEX.md`.

7. **Run `/compact-context`** to fold the deploy summary into `context/summaries/`.

8. **Report back** with: REL-id, runbook outcome, any rollback events, and the link to the release note.

## Notes

- The runbook is the protocol. Don't improvise mid-deploy. If you'd improvise, you'd skip the runbook — and you'd lose the audit trail.
- After-the-fact runbooks (writing the runbook after deploying) are forbidden by this framework. They defeat the safety property.
