---
description: Run a retrospective on a completed feature, extracting lessons into context/
argument-hint: REL-NNN (or UAT-NNN if not deployed)
---

# /retro

Runs a structured retrospective on a completed feature and folds the lessons into `context/` so the next feature benefits.

## What you (Claude) should do

1. **Read the trail end-to-end:**
   - REQ-NNN (intake)
   - SPEC-NNN, TSPEC-NNN, related DECs
   - PLAN-NNN, BUILD log
   - QA-NNN, SEC-NNN
   - UAT-NNN
   - REL-NNN (if deployed)

2. **Ask the user (or proxy if unavailable)** four questions, one at a time:
   - What went well?
   - What was harder than expected, and why?
   - What surprised the stakeholder?
   - What would you do differently next time?

3. **Identify lesson candidates.** For each lesson, decide:
   - Is it a **convention** to adopt? → propose an addition to `context/tech-profile.md`
   - Is it a **pattern** worth reusing? → propose a new `context/patterns/<name>.md`
   - Is it a **process tweak**? → propose an edit to an agent or command
   - Is it a **risk** to watch for? → propose a domain-glossary note or charter constraint
   - Is it just a **one-off**? → log and move on

4. **Get user approval** on each proposed change (use AskUserQuestion for batched approvals).

5. **Make the approved edits.** Use the `context-curator` agent for `context/` edits.

6. **Write a brief retro note** to `context/summaries/RETRO-<REL-id>.md` with the four questions, their answers, and the changes made.

7. **Append a `retro` event** to `logs/sessions.jsonl`.

## Notes

- Retros are short — 15-30 minutes of conversation, not a slog.
- The discipline is to *act* on the lesson, not just record it. A retro that doesn't change anything is wasted.
- If multiple retros surface the same lesson, that's a signal to make a deeper change (e.g., revise an agent prompt).
