# Thinking budgets

Claude can think internally (with the `thinking` parameter) before producing a visible response. Thinking tokens cost the same as output tokens but they buy you *quality on hard reasoning*. The optimisation is: use them where they pay off, skip them where they don't.

## When extended thinking pays off

- **Architect choices** with multiple options and intertwined trade-offs (TSPEC drafting)
- **Planner work** decomposing a complex TSPEC into a phased plan
- **Debugging tasks** where the root cause requires multi-step inference
- **Security review** of a non-trivial change surface
- **Self-critique** of a draft spec or plan

## When extended thinking is wasted

- **Mechanical tasks** the implementer does — apply a known pattern to a known file
- **Lookups** — "what's in this file?", "what's the next available ID?"
- **Status reporting** — reading INDEX files and summarising
- **Format conversion** — turning intake text into a refined REQ template
- **Anything where the answer follows from a clear rule**

## Recommended budgets per agent role

| Agent | Thinking budget | Why |
|---|---|---|
| `domain-expert` | medium (2k tokens) | Needs to consider edge cases, regulatory angles |
| `requirements-analyst` | low (1k tokens) | Mostly transformation; only deep on ambiguity |
| `spec-writer` | medium (2k tokens) | Shape choices matter |
| `architect` | high (4k tokens) | Multi-option reasoning is the core of the role |
| `planner` | high (4k tokens) | Sequencing and dependency analysis benefits |
| `implementer` | none or minimal (≤500) | Mechanical; thinking is a smell — should have stopped |
| `qa-engineer` | low (1k tokens) | Mostly checklist; deeper on edge cases |
| `security-reviewer` | medium (2k tokens) | Threat reasoning benefits |
| `uat-facilitator` | low (1k tokens) | Process-heavy, not analysis-heavy |
| `context-curator` | medium (2k tokens) | Compression requires judgment |

## The implementer rule

If the `implementer` agent finds itself reaching for extended thinking, that's a signal — the plan is under-specified. Stop the build, route back to the planner for a revision. Thinking-in-the-implementer is the framework's most expensive failure mode: it means the plan didn't pay off the architect's work.

## How to tune

Default to the table above. After 3-5 runs of an agent, look at:

- **Output quality** — did thinking help?
- **Cost** — did the thinking budget consume >30% of the response cost?

If quality is fine with less, reduce. If outputs are shallow, increase.

## How thinking interacts with caching

Thinking tokens are *not* cached. So even with prompt caching working well, a high thinking budget is a real cost per call. Don't over-spend on agents that run dozens of times per session (like `implementer`).

## Cross-reference

- [token-budgets.md](token-budgets.md) — combine output budgets with thinking budgets for total cost control.
- [self-critique.md](self-critique.md) — self-critique uses thinking heavily, so budget it explicitly.
