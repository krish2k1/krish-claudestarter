---
description: Initialise a new project — populate context/ files via guided conversation
argument-hint: (no args)
---

# /init-project

Run this once when you clone this framework as the seed for a new product. It populates `context/project-charter.md`, `context/domain-glossary.md`, `context/tech-profile.md`, and `context/architecture-snapshot.md` through a guided conversation, then logs the initialisation.

## What you (Claude) should do

1. **Confirm this is a fresh init.** Read `context/project-charter.md`. If it has been edited beyond the template placeholders, stop and ask the user whether they really want to re-init.

2. **Have the conversation.** Ask the user the questions below, one or two at a time, using AskUserQuestion where multiple-choice is appropriate. Do not ask all at once — make it a real conversation. Take their answers and fill in the templates.

   **For the charter:**
   - What is this product, in one sentence?
   - Who are the users? (primary + secondary roles)
   - What is the success metric — how will you know it worked?
   - What are the non-negotiable constraints? (regulatory, performance, budget, team-size, timeline)
   - What is explicitly out of scope?

   **For the glossary:**
   - What domain are we in? (e.g., "amateur sports tournaments", "B2B invoicing", "patient intake")
   - What 5-10 terms have specific meanings in this domain that a generalist would get wrong?

   **For the tech profile:**
   - Language(s) and runtime(s)?
   - Framework(s)?
   - Database / data store(s)?
   - Auth solution?
   - Testing libraries?
   - Lint / format conventions?
   - Any banned patterns or libraries?
   - Any preferred patterns (e.g., "always use Zod for boundary validation")?

   **For the architecture snapshot:**
   - If greenfield: skip for now, populate after first /architect.
   - If brownfield: ask the user to sketch the current architecture. Reflect it back, save.

3. **Write the four context files.** Use the templates in `context/_templates/`. Fill in everything answered; leave `TODO: ...` for anything unanswered with a note about who should answer it.

4. **Seed the indexes.** Create empty `INDEX.md` files in `requirements/`, `specs/`, `decisions/`, `plans/`, `qa/`, `uat/`, `deployment/` if they don't exist.

5. **Write ADR-0001.** Title: "Adopted spec-driven development framework." Body: 2-3 paragraphs explaining why this team chose this workflow. Use the user's words where possible.

6. **Initialise the log.** Append a `project_initialised` event to `logs/sessions.jsonl`.

7. **Report back** with:
   - A summary of what was populated
   - What's still `TODO:` and who needs to fill it
   - Recommended next command: `/intake "..."` for the first requirement

## Notes

- The conversation should feel like onboarding a new engineer, not filling a form. Take time to clarify.
- If the user pastes in existing docs (charter, RFC, product brief), extract from them — don't make the user re-type.
- If the user is impatient and skips questions, accept terse answers and mark `TODO:` rather than blocking.
