# Parallel execution

Multiple tool calls in a single assistant turn run in parallel. Cost is unchanged (you pay for the same tokens either way) but wall-clock time collapses to the slowest call. For multi-file reads, multi-grep searches, or multi-subagent dispatch, this is free latency.

## The rule

If two or more tool calls have **no data dependency between them**, send them in one assistant turn.

## Patterns where parallel is obvious

- **Onboarding read.** Read `CLAUDE.md`, the 4 main context files, and the relevant INDEX in one turn — 6 reads, single round-trip.
- **Status check.** Read all 7 INDEX files in parallel.
- **Multi-subagent dispatch.** `/qa` runs `qa-engineer` + `security-reviewer` in parallel.
- **Multi-search.** Grep for symbol X in path A and symbol Y in path B simultaneously.

## Patterns where parallel breaks

- **Dependent results.** If call B's input depends on call A's output, you must wait. Don't fake it with placeholders.
- **Resource contention.** Two parallel writes to the same file. Don't.
- **State-mutating commands.** Two parallel `git commit`s. Don't.

## Anti-patterns

```
# Bad: 3 round-trips for independent reads
Read(A)
... wait ...
Read(B)
... wait ...
Read(C)

# Good: 1 round-trip
Read(A); Read(B); Read(C)   # all in one assistant message
```

```
# Bad: sequential subagent dispatch
Agent(qa); wait
Agent(sec); wait

# Good: parallel dispatch
Agent(qa); Agent(sec)       # both in one message
```

## Plan-level parallelism

The `planner` marks tasks as `Parallelisable with:` in PLAN files. `/build` honours those markers and dispatches multiple `implementer` agents in one turn for parallelisable siblings.

Watch the dependency graph — sometimes "parallel" tasks share an implicit dependency (e.g., both depend on the same migration). The planner is responsible for catching those; if you spot one as orchestrator, sequentialise.

## Cross-reference

- [subagent-delegation.md](subagent-delegation.md) — parallel subagents is a special case.
- [thinking-budgets.md](thinking-budgets.md) — agents running in parallel each pay their own thinking cost; budget accordingly.
