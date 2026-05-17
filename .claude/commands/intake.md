---
description: Take in a raw requirement and refine it (Stage 1)
argument-hint: "<raw requirement text or path to a file>"
---

# /intake

Captures a raw stakeholder requirement and converts it into a refined, structured requirement document with acceptance criteria.

## What you (Claude) should do

1. **Confirm the input.** The argument is either inline text or a path to a file (transcript, brief, screenshot). Read whatever it is. If unclear, ask.

2. **Spawn the `requirements-analyst` subagent.** Pass it:
   - The raw input verbatim
   - The current contents of `context/project-charter.md` and `context/domain-glossary.md`
   - The current contents of `requirements/INDEX.md` so it can check for duplicates

3. **If the analyst flags need for domain depth**, spawn `domain-expert` and feed the result back to the analyst.

4. **If the analyst lists open questions that block scoping**, surface them to the user before saving. Use AskUserQuestion if there are 2-4 discrete choices; otherwise ask in conversation.

5. **The analyst will save** the refined requirement to `requirements/refined/REQ-NNN.md`, the raw input to `requirements/intake/RAW-NNN.md`, and update `requirements/INDEX.md`.

6. **Report back** with:
   - The new REQ-id
   - A 2-sentence summary
   - Any remaining open questions
   - Recommended next command: `/spec REQ-NNN` once questions are resolved

## Notes

- Never start writing a spec from `/intake`. Refining and specifying are different acts of thinking.
- If the raw input is actually a defect / bug rather than a new feature, still go through intake — defects flow through the same pipeline so they get the same audit trail.
- If the raw input is a tiny one-line tweak (typo, label change), tell the user honestly that full intake is overkill and offer to just do it.
