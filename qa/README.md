# qa/

Quality assurance artifacts produced by `qa-engineer` and `security-reviewer`.

## Subdirectories

- `test-plans/TESTPLAN-NNN.md` — the executable test plan for a build, written by qa-engineer
- `reports/QA-NNN.md` — execution report with verdict (PASS / FAIL / PASS-WITH-DEFECTS)
- `reports/SEC-NNN.md` — security review report with severity-rated findings

## Lifecycle

A QA artifact's lifecycle mirrors the build it tests. Once the build is shipped (via `/deploy`), the QA report is read-only — it's the historical record of what was verified at that point.

## Defects

QA never fixes. Every defect is filed back into the workflow as a refined REQ with the source noted (`source: "QA report QA-NNN, defect D-X"`). This keeps the audit trail honest.

## Indexing

See `INDEX.md` for the registry.
