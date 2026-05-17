---
description: Record an architectural decision as an ADR
argument-hint: "<short topic>"
---

# /decision

Records a non-obvious decision as an Architectural Decision Record (ADR). Use during any stage when you make a choice that isn't trivial — library selection, schema shape, naming convention, async vs sync, etc.

## What you (Claude) should do

1. **Read `decisions/INDEX.md`** to get the next DEC number and check for related decisions.

2. **Gather the context.** Ask the user (or pull from the conversation):
   - What's the decision about?
   - What forces are at play (constraints, requirements, prior art)?
   - What options did we consider?
   - Which one are we picking, and why?
   - What does this make easier, and what does this make harder?
   - What would have to change to reverse this?

3. **Write the ADR** to `decisions/DEC-NNNN.md` using the template at `decisions/_template.md`. Key fields:
   - `status: proposed` initially; `accepted` after the user confirms
   - At least 2 options considered with honest trade-offs
   - Explicit "consequences" section — both upside and downside

4. **Update `decisions/INDEX.md`** with the new entry.

5. **Cross-link.** If the decision is tied to a SPEC, TSPEC, PLAN, or another DEC, add the references in frontmatter and in those artifacts' `related_decisions` lists.

6. **Report back** with the DEC-id and a one-line summary.

## Notes

- A good ADR can be revisited 18 months later by someone who wasn't in the room and they can understand both *what* was decided and *why*. Optimise for that reader.
- "We chose X" without honest alternatives considered is not an ADR, it's a memo. Always list real alternatives.
- Superseding: to reverse a decision, write a new ADR (DEC-MMM) and mark the old one `status: superseded by DEC-MMM`. Don't edit the old one.
- Sealed ADRs (status `accepted` or `superseded`) cannot be edited (enforced by hook). Supersede instead.
