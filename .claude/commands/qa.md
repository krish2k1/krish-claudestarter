---
description: Run QA + security review on a completed build (Stage 6)
argument-hint: BUILD-NNN
---

# /qa

Runs `qa-engineer` and (when applicable) `security-reviewer` in parallel against a completed build.

## What you (Claude) should do

1. **Read `logs/builds/BUILD-NNN.md`.** Confirm the build is complete (all tasks checked, no open stop conditions).

2. **Decide whether security review is mandatory.** Required if the build touched any of: auth, authz, sessions, password handling, PII, payments, secrets, cryptography, external boundaries, privilege escalation, file uploads, deserialisation. If unsure, run it — it's cheap.

3. **Spawn agents in parallel** (single message, multiple Agent calls):
   - `qa-engineer` with the SPEC, TSPEC, PLAN, BUILD log, and git range
   - `security-reviewer` (if applicable) with the same plus a focus on the threat surface

4. **Wait for both reports.**
   - `qa-engineer` produces `qa/reports/QA-NNN.md` + `qa/test-plans/TESTPLAN-NNN.md`
   - `security-reviewer` produces `qa/reports/SEC-NNN.md`
   - Both file defects as REQs via `/intake` (with source noted).

5. **Update `qa/INDEX.md`**.

6. **Decide the gate:**
   - **QA FAIL or SEC critical/high** → STOP. Show defects to user. Recommend: fix via the workflow (the filed REQs become the next intake → spec → plan → build cycle), or accept and document the deviation.
   - **QA PASS or PASS-WITH-DEFECTS + SEC clean or low-only** → GREEN. Recommended next: `/uat QA-NNN`.

7. **Report back** with: QA verdict, SEC verdict, defect counts by severity, and the recommended next step.

## Notes

- QA never fixes. Fixes go through the workflow.
- A passing test suite is necessary but not sufficient for QA pass. The QA engineer must independently verify SPEC acceptance criteria.
- If QA has to skip something (e.g., couldn't drive the UI in this environment), the report says so. Don't paper over it.
