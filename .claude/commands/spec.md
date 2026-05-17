---
description: Write the product spec from a refined requirement (Stage 2)
argument-hint: REQ-NNN
---

# /spec

Produces a product specification (what + why) from a refined requirement.

## What you (Claude) should do

1. **Read `requirements/refined/REQ-NNN.md`.** If status is not `refined` or if any `Open questions` are unchecked, stop and tell the user what's blocking.

2. **Spawn the `spec-writer` subagent.** Pass it:
   - The refined requirement
   - `context/project-charter.md`, `context/domain-glossary.md`
   - Pointers to `specs/INDEX.md` and any superseded specs

3. **Review the draft spec with the user.** Show the draft and ask:
   - Are the goals correct?
   - Are the non-goals tight enough?
   - Are the acceptance criteria measurable?
   - Any user scenarios missing?
   Iterate until the user is satisfied.

4. **Save** as `specs/product/SPEC-NNN.md` with `status: draft` until the user explicitly approves, then `status: approved`. Update `specs/INDEX.md`.

5. **Mark the requirement** `status: in-spec` and link the SPEC-id in its frontmatter.

6. **Report back** with the SPEC-id and recommended next command: `/architect SPEC-NNN`.

## Notes

- The product spec describes behaviour, not implementation. Push back if the user (or you) tries to specify tech here.
- Sealing happens later, after `/architect` approves. A `draft` spec can be edited; an `approved` spec can be edited with care; a `sealed` spec cannot — it must be superseded.
