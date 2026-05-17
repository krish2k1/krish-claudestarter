---
description: Fast-path a trivial change (typo, comment, formatting) without the full workflow
argument-hint: "<description of the change>"
---

# /quick

For changes too small to justify the full workflow — typos, comment edits, formatting, a one-line bugfix with no behavioural ambiguity. Logs the change for auditability without forcing the full ceremony.

## When this is appropriate

- Typo in a string literal
- Comment edit / docstring polish
- Formatting (whitespace, import sort)
- One-line bugfix where the SPEC didn't promise different behaviour and the fix is mechanically correct
- Dependency version bump within the same minor version with no changelog drama

## When it's NOT appropriate (use the full workflow)

- Anything a stakeholder would notice the change to
- Anything touching auth, PII, payments, secrets
- Anything changing API contracts or DB schema
- Anything that needs a test (if it needs a test, it needs a plan)
- "Small refactor while I'm here" — no. That's a new requirement.

## What you (Claude) should do

1. **Sanity check** the change against the lists above. If in doubt, push the user toward `/intake`.

2. **Make the change.** One commit, with message:
   ```
   chore(quick): <description>

   /quick fast-path
   No SPEC, no PLAN. Justification: <one sentence>.
   ```

3. **Append a `quick` event** to `logs/sessions.jsonl` with the commit hash, files touched, and the justification you wrote in the commit body.

4. **Report back** with the commit hash and a 1-line summary.

## Notes

- The justification is non-optional. It's how the audit trail stays honest even on fast-path changes.
- If you find yourself reaching for `/quick` more than once in a session, that's a smell. Either the workflow is too heavy for your project's actual reality (revise the agents to be lighter) or you're papering over scope creep.
