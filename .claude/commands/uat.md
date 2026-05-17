---
description: Run User Acceptance Testing on a QA-passed feature (Stage 7)
argument-hint: QA-NNN
---

# /uat

Runs `uat-facilitator` to walk a QA-passed feature through stakeholder acceptance.

## What you (Claude) should do

1. **Read `qa/reports/QA-NNN.md`.** Verdict must be PASS or PASS-WITH-DEFECTS (with the user having accepted the defect log).

2. **Identify the stakeholder.** Ask the user who is signing UAT — name and role. If the stakeholder is not in the conversation, decide whether to:
   - Pause and wait for them
   - Generate an async UAT script for them to run themselves
   - Have the user proxy as the stakeholder (allowed but recorded as such in the report)

3. **Spawn the `uat-facilitator` subagent.** Pass it the SPEC, the QA report, and the stakeholder identity.

4. **The facilitator drafts scenarios** at `uat/scenarios/UATSCEN-NNN.md` and proposes a mode (live walkthrough vs async script). Approve the mode with the user.

5. **Run UAT.** Capture every stakeholder utterance *verbatim*. Use AskUserQuestion freely — the stakeholder may be answering in real time.

6. **The facilitator produces** `uat/feedback/UAT-NNN.md` with verdict (SIGNED / REJECTED / CONDITIONAL) and files findings as REQs.

7. **Update `uat/INDEX.md`**.

8. **Decide the gate:**
   - **REJECTED** → STOP. The filed findings become the next workflow loop.
   - **CONDITIONAL** → user explicitly accepts the conditions, then proceed.
   - **SIGNED** → green. Recommended next: `/deploy UAT-NNN`.

## Notes

- The verbatim feedback is the most valuable artifact in the framework. It's what informs better intake next time. Do not paraphrase or sanitize.
- If the stakeholder is unavailable and the team is impatient, you can proceed with the user proxying — but the report records that explicitly so the audit trail is honest.
