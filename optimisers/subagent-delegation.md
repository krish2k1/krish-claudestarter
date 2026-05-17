# Subagent delegation

Each subagent runs in its own context window. Whatever the subagent reads does not pollute the parent's context — only the subagent's final report comes back. This is one of the cheapest quality + cost levers available.

## When to delegate

- **Big derivation, small answer.** You need a 3-line summary that requires reading 8 files. Delegate. The 8 files never enter your context.
- **Parallel investigations.** Three independent questions. Dispatch three agents in one batch. Wall-clock cut, your context stays clean.
- **Specialist judgment.** A `security-reviewer` brings calibrated severity judgment that a generalist orchestrator doesn't have.
- **Repeatable mechanical tasks** — `implementer` agents run one task each so a parent build orchestrator never holds the code in context.

## When NOT to delegate

- **You need to see the raw material yourself** to make the next decision. A delegated agent's summary is filtered — you can't ask follow-ups about specifics it didn't mention.
- **The task is one quick tool call.** Spinning up an agent for a single `Read` is overhead.
- **The agent would just call your same tools without specialised judgment.** No specialisation = no value-add.

## The handoff discipline

When you delegate, the briefing prompt is the entire context the agent has. It cannot see your conversation, your prior tool outputs, or your reasoning. Write the prompt like an onboarding doc for a smart colleague who walked in cold:

1. **Goal** in one sentence
2. **Background** — why this matters, what you've already ruled out
3. **Inputs** — exact paths, IDs, or material to read
4. **Constraints** — what they may NOT do (touching unrelated files, making decisions outside scope)
5. **Output shape** — what report you need back, in what form, under what token budget

A vague briefing produces vague work. A briefing in [caveman style](caveman-prompting.md) with a [structured output](structured-outputs.md) shape produces tight work.

## Parallel dispatch

When tasks are independent, send all subagent calls in a *single* assistant turn (multiple tool calls in one message). They run in parallel. This is one of the few cases where you control wall-clock latency directly.

Anti-pattern: sequential dispatch when parallel would work.

```
# Bad
dispatch(A); wait; dispatch(B); wait; dispatch(C); wait

# Good
dispatch(A, B, C); wait once
```

## Trust-but-verify

A subagent's report describes what it *intended* to do, not necessarily what it *did*. For high-stakes work (code changes, deployments, file writes), verify the result before reporting "done." For research-only work (questions, lookups), the report is usually enough.

## Cross-reference

- [parallel-execution.md](parallel-execution.md) — siblings of subagents (parallel tool calls in general).
- [caveman-prompting.md](caveman-prompting.md) — caveman-style briefing is the cheapest dispatch.
- [token-budgets.md](token-budgets.md) — give every subagent a budget so it self-limits.
