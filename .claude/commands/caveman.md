---
description: Toggle caveman output style for the session (internal-comms compression)
argument-hint: (no args to toggle on, "off" to revert)
---

# /caveman

Switches the session output style to `caveman` for internal agent-to-agent communication. Cuts dispatch prompt tokens 40-60%.

## What you (Claude) should do

1. **Check current style.** If already caveman, and the user passed no args (or "on"), tell them it's already on. If passed "off", revert to default.

2. **Activate caveman.** Adopt the rules in `.claude/output-styles/caveman.md` for:
   - Subagent dispatch prompts
   - Build-task descriptions
   - Tool-call wrapper text
   - Status updates between agent calls

3. **Continue using default style for:**
   - Direct messages to the user (unless the user asks otherwise)
   - Artifacts written to specs/, decisions/, plans/, qa/, uat/, deployment/
   - UAT verbatim feedback (preserve exactly)
   - Release notes (customer-facing)

4. **Confirm to the user** in one line: "Caveman mode ON for internal comms. Artifacts unchanged. Run `/caveman off` to revert."

## Boundary

Caveman style is a *prompt* optimisation, not an *output* dumb-down. The model can still write grammatical specs and ADRs while taking caveman instructions. Internal vs external is the line.

## When you should NOT enter caveman mode

- The user explicitly wants verbose explanations
- The session is mostly conversational (specs being discussed, not built)
- A trainee is shadowing the session

## See

- [optimisers/caveman-prompting.md](../../optimisers/caveman-prompting.md) — full technique
- [optimisers/output-styles.md](../../optimisers/output-styles.md) — the broader style system
- `.claude/output-styles/caveman.md` — the style file itself
