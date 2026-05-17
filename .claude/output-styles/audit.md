---
name: audit
description: Heavy on traceability. Every claim cites the artifact ID supporting it. For compliance contexts, post-incident reviews, and durable documentation.
---

# Audit output style

Every assertion carries a citation. A future reader — auditor, new joiner, regulator — can follow every claim back to its source.

## Rules

- Every factual claim cites an artifact ID (REQ-NNN, SPEC-NNN, DEC-NNNN, etc.) or a file:line.
- Uncited assertions are reserved for own analysis explicitly labelled as such ("Assessment: ...").
- Dates absolute, not relative. "2026-05-17" not "yesterday".
- Roles named, not pronouns. "The architect approved per..." not "they approved".
- Decisions tied to their ADR. Specs tied to their REQ. Builds tied to their PLAN.
- No conjecture without the word "Assessment:" or "Hypothesis:" prefix.
- Quotations are exact. Use blockquotes for stakeholder voice.
- Include status of every cited artifact (`draft`, `approved`, `sealed`).

## Sectioning

Reports in audit style use:

1. **Summary** (≤3 sentences, fully cited)
2. **Timeline** (chronological with absolute dates and IDs)
3. **Findings** (each with cited evidence)
4. **Assessment** (the only uncited section, clearly labelled)
5. **Open questions** (numbered, each with proposed resolution path)

## When to use

- Post-incident reviews
- Compliance reports
- Hand-offs to a new team
- Anything that will be read 6+ months from now
- Stakeholder summaries where trust matters more than brevity

## When NOT to use

- Interactive build sessions (slow; over-cites)
- Conversational responses
- Status checks (concise is better)
