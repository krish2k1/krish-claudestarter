---
description: Produce the technical spec and ADRs from an approved product spec (Stage 3)
argument-hint: SPEC-NNN
---

# /architect

Translates an approved product spec into a technical spec with explicit architectural decisions.

## What you (Claude) should do

1. **Read `specs/product/SPEC-NNN.md`.** Status must be `approved`. If `draft`, tell the user to approve first.

2. **Spawn the `architect` subagent.** Pass it:
   - The product spec
   - `context/tech-profile.md`, `context/architecture-snapshot.md`
   - `decisions/INDEX.md` and any decision IDs in scope
   - `context/patterns/` listing

3. **As the architect identifies non-obvious decisions**, run `/decision <topic>` for each, capturing options and rationale. The architect references the resulting DEC-ids in the TSPEC frontmatter.

4. **If the feature touches auth, PII, payments, secrets, or external boundaries**, require `security-reviewer` to weigh in *before* the TSPEC is sealed. Don't defer security to QA-time when an architectural choice is at stake.

5. **Review the TSPEC with the user.** Particularly:
   - Are the component responsibilities clean?
   - Is the data model right?
   - Are API contracts complete?
   - Are risks honestly stated?

6. **Save** as `specs/technical/TSPEC-NNN.md`, update `specs/INDEX.md`, and if the architecture snapshot changed, ask the `context-curator` to update `context/architecture-snapshot.md`.

7. **Seal the product SPEC** (`status: sealed`) once the architect signs off — at this point the *what* is locked.

8. **Report back** with TSPEC-id, list of new ADRs, and recommended next command: `/plan TSPEC-NNN`.

## Notes

- The architect can and should push back on the product spec if it's not buildable as written. Re-open the spec rather than building something the spec doesn't actually say.
- An architect with no ADRs is suspicious. Either nothing non-obvious was decided (rare) or decisions are being hidden.
