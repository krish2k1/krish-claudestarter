# optimisers/

A playbook of high-leverage techniques to cut Claude token cost and lift output quality. These are not opinions — each one has a measurable effect on latency, $/task, or correctness.

## Why a directory of its own

Optimisations are easy to read and forget. By making them first-class artifacts that agents and humans can be pointed to ("see optimisers/caveman-prompting.md"), the techniques actually get used. They also become things you can *audit* — "did the planner follow optimisers/structured-outputs.md?" is a real question.

## The catalog

| # | Technique | When to reach for it | Typical effect |
|---|---|---|---|
| 1 | [Prompt caching](prompt-caching.md) | Long stable system prompts read every turn | -50-90% input cost on cached prefix |
| 2 | [Caveman prompting](caveman-prompting.md) | Internal agent-to-agent comms, repetitive instructions | -40-60% prompt tokens |
| 3 | [Thinking budgets](thinking-budgets.md) | Complex reasoning vs. mechanical tasks | Quality up on hard tasks, cost flat on easy |
| 4 | [Subagent delegation](subagent-delegation.md) | Big derivation, small answer | Main thread stays lean |
| 5 | [Context compaction](context-compaction.md) | After every phase | Flat session token usage over project life |
| 6 | [Parallel execution](parallel-execution.md) | Independent tool calls or independent subagents | Wall-clock cut, cost flat |
| 7 | [Structured outputs](structured-outputs.md) | Outputs another agent or program will parse | Eliminates parsing failures + retries |
| 8 | [Self-critique loops](self-critique.md) | Specs, plans, ADRs before sealing | Catches ~40% of issues before user sees them |
| 9 | [Token budgets per agent](token-budgets.md) | Always — set the budget, agent stops at threshold | Prevents runaway agents |
| 10 | [Few-shot examples](few-shot-examples.md) | Pattern is hard to describe in prose | Examples beat instructions for shape-sensitive tasks |
| 11 | [Reference-by-ID](reference-by-id.md) | Cross-artifact pointers | Reads scale with need, not artifact count |
| 12 | [Output-style switching](output-styles.md) | Different audiences, different verbosity | One framework, multiple modes |

## How to use this catalog

- **When designing a new agent prompt:** read at least #1, #2, #7, #9, #10. Most agent prompts in this framework already follow these.
- **When per-session token usage feels high:** run `/optimise`. It scans recent activity and recommends specific techniques to apply.
- **When an agent is producing inconsistent shape:** apply #7 (structured outputs) — add a JSON schema or example output.
- **When an agent is producing wordy garbage:** apply #2 (caveman) for its internal prompt and #12 (output style) for its external output.

## How they compose

```
Stable prompts → cached (#1)
   composed in caveman style (#2) for internal agent comms
   with token budgets (#9) so they self-limit
   producing structured outputs (#7)
   reviewed via self-critique (#8) for quality artifacts
   dispatched in parallel (#6) when independent
   delegated to subagents (#4) when derivation is heavy
   summarised by the curator (#5) after each phase
   referenced by ID (#11) instead of re-quoted
   rendered in the right output style (#12) for the audience
   with thinking budgets (#3) tuned per task class
   and few-shot examples (#10) where prose is awkward
```

That stack is the whole game. Apply 3-4 of them well and you outperform most teams using Claude.

## Measuring effect

You cannot improve what you do not measure. Track at minimum:

- **Tokens per session** (sum of input+output from `logs/sessions.jsonl` once an LLM-event log is added)
- **Cache hit rate** (Anthropic's API returns `usage.cache_read_input_tokens` — log it)
- **Compaction savings** (the `context-curator` already reports `tokens_saved_estimate`)
- **Self-critique catch rate** (count of critique-driven revisions vs. shipped-as-first-draft)

Without measurement, optimiser claims are vibes. With it, you can defend them.

## What's deliberately NOT here

- Anything that requires a separate inference provider or model swap (out of scope; project-level choice)
- Compression libraries that pre-process prompts before sending (e.g., LLMLingua) — useful but adds infra; consider only if cache + caveman aren't enough
- Self-consistency sampling (run N times, take majority) — too expensive for the quality lift in this workflow
- Tree-of-thoughts and similar academic patterns — Claude's native reasoning is strong enough that these add cost without proportional gain in our use cases
