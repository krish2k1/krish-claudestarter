---
description: Switch the session output style (default | concise | audit | caveman | off)
argument-hint: "<style-name> | off"
---

# /style

Switches the session output style. Lighter alternative to `/caveman` when you want a different specific style.

## What you (Claude) should do

1. **Read the argument.**
   - `default` — balanced, the fallback
   - `concise` — terse, grammatical, for engineer audiences
   - `audit` — heavy on traceability, for compliance and durable docs
   - `caveman` — minimal tokens, internal-only (use `/caveman` as shorthand)
   - `off` — revert to default

2. **Load the style file** from `.claude/output-styles/<name>.md`. If the file doesn't exist, tell the user and list available styles.

3. **Adopt the style** for the rest of the session, applying the same internal-vs-external boundary as `/caveman` (artifacts that go to durable files keep their format, conversation messages follow the style).

4. **Confirm in one line:** "Style: <name>. Run `/style off` to revert."

## See

[optimisers/output-styles.md](../../optimisers/output-styles.md)
