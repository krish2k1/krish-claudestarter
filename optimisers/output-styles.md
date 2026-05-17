# Output styles

The framework ships with multiple output styles that you can switch into for the current session. Each style optimises for a different audience and a different cost/quality trade-off.

## Available styles

| Style | Audience | When to use |
|---|---|---|
| `default` | Mixed | Balanced — what Claude does without overrides |
| `caveman` | Internal — agent-to-agent | High-iteration internal work; cuts tokens 40-60% |
| `concise` | Engineer reader | Code review, status updates, build reports |
| `audit` | Compliance / future reader | Specs, ADRs, runbooks — heavy on traceability |

Files live in `.claude/output-styles/<name>.md`.

## How to switch

- `/caveman` toggles caveman mode on/off
- `/style <name>` selects a named style for the session
- `/style off` reverts to default

## What a style actually controls

- **Verbosity** — words per sentence, sentences per paragraph
- **Headers and bullets** — when to use which
- **Tone** — formal vs. terse vs. conversational
- **Filler** — explicit ban on "great question", "let me", "I think"
- **Trailing summary** — keep or kill the recap at the end

A style does *not* change behaviour, only delivery. The same task in caveman mode does the same thing — just reports back in caveman speech.

## Compounding with internal-vs-external

The framework distinguishes:

- **Internal output** — to other agents, to the orchestrator. Caveman or concise.
- **External output** — to the user, to stakeholders, to durable artifacts. Default or audit.

When you (the orchestrator) are in caveman mode, your dispatch prompts use caveman, but the artifacts the dispatched agents *write* (specs, plans, ADRs) still use the artifact's own format. Style does not bleed into artifacts unless you explicitly want it to.

## Anti-pattern: caveman in artifacts

Specs and ADRs in caveman style look careless to a stakeholder. They also age badly — a future reader can't tell whether the caveman style was intentional or whether the spec was rushed. Use caveman for transient agent comms only.

## Cross-reference

- [caveman-prompting.md](caveman-prompting.md) — the technique behind the caveman style.
- `.claude/output-styles/` — the style files themselves.
