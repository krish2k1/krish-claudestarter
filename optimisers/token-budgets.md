# Token budgets per agent

Every agent in this framework declares an output token budget in its frontmatter. Hitting the budget triggers a stop-and-report rather than silent truncation or runaway generation.

## Why budgets

- **Predictable cost.** You can estimate the cost of running a phase without surprises.
- **Forcing function for compression.** An agent that knows it has 800 tokens to summarise writes a tighter summary.
- **Anti-runaway.** The classic failure of LLM agents is "and then I'll just also..." — budgets cut it off.

## Recommended budgets

| Agent | Output budget (tokens) | Rationale |
|---|---|---|
| `domain-expert` | 1200 | Structured analysis, not an essay |
| `requirements-analyst` | 1500 | REQ template + summary |
| `spec-writer` | 2500 | SPEC is longer, but bounded |
| `architect` | 4000 | TSPEC is the longest legitimate artifact |
| `planner` | 5000 | Plans can be big; if over, split into milestones |
| `implementer` | 2000 per task | If exceeded, task was too big |
| `qa-engineer` | 2500 | Report + test plan |
| `security-reviewer` | 2000 | Findings list, not prose essay |
| `uat-facilitator` | 1500 (plus verbatim feedback uncapped) | Process artifact |
| `context-curator` | 1500 | Compaction is the job — budget enforces it |

## How to enforce

In agent frontmatter:

```yaml
---
name: planner
description: ...
tools: Read, Write, Edit, Grep, Glob, Bash
model: opus
token_budget: 5000
on_budget_exceeded: stop_and_report
---
```

In the agent's prompt body, repeat the budget so the model is steered:

```
TOKEN BUDGET: 5000 OUTPUT TOKENS.
IF YOU EXCEED: STOP. REPORT WHAT YOU FINISHED. ASK FOR SPLIT.
```

## Subagent dispatch budget

When the orchestrator dispatches a subagent, pass an output budget in the briefing:

```
REPORT FORMAT:
  budget: ≤500 tokens
  shape: <structured-output template>
```

Subagents that respect their budget are dispatchable in parallel without cost surprises.

## What "exceeded" should do

- **Implementer:** stop, log a checkpoint, surface to user — the task was too big, the planner should split.
- **Planner:** stop, report what phases are complete, ask the user to confirm splitting into milestones.
- **Spec/architect:** stop, ask whether to split the spec or accept a longer-than-budget output.
- **Curator:** if it can't summarise within budget, the inputs are too varied — recommend splitting compaction by area.

Never silently produce a truncated artifact. Either fit the budget or stop and ask.

## Cross-reference

- [caveman-prompting.md](caveman-prompting.md) — caveman cuts tokens at the input side; budgets cut at the output side.
- [thinking-budgets.md](thinking-budgets.md) — separately budgeted; both apply.
