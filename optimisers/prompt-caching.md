# Prompt caching

Anthropic supports caching of stable prefixes of a prompt. A cache read costs ~10% of a normal input token. For agents whose system prompt + context dwarfs the per-turn user message — which is *every* agent in this framework — this is the single highest-leverage optimisation available.

## The rule

**Put stable content first, dynamic content last.** The cache breakpoint is positional. Anything before it gets cached; anything after won't be.

## What is "stable" in this framework

- The agent's prompt file (`.claude/agents/<name>.md`) — never changes mid-session
- `CLAUDE.md`
- `context/project-charter.md`
- `context/tech-profile.md`
- `context/domain-glossary.md` (changes occasionally — still cache, accept occasional cache miss)
- `context/architecture-snapshot.md`

## What is "dynamic"

- The specific task being given to the agent
- The artifact being read for this turn
- Recent tool outputs

## How to structure an agent invocation for cache hits

When you (the orchestrator) dispatch a subagent, structure the prompt as:

```
[1] Agent role definition (from .claude/agents/<name>.md)
[2] Stable project context (CLAUDE.md + 4 main context files)
[3] Stable reference material (relevant INDEX.md, related ADRs)
─────────── cache breakpoint ───────────
[4] Specific task: what to do this turn
[5] Specific inputs: artifact ID(s), file paths
```

When the same agent is called again later in the same session (or within 5 minutes for default TTL, 1 hour for extended TTL beta), sections [1]–[3] are read from cache.

## Anti-patterns

- **Interleaving dynamic and stable.** Don't sprinkle "Note: the user just said X" inside the role definition. Append it at the end.
- **Putting timestamps in stable sections.** A `created: <today>` line in a header invalidates the cache for every session that follows. Put dates at the bottom or omit.
- **Rewriting context files mid-session.** The `context-curator` should edit `context/` *between* sessions or at clear phase boundaries, not during active build. Mid-session edits invalidate cache for the rest of the session.

## TTL

- Default: 5 minutes. Long enough for a single coherent session.
- Extended (1 hour): worth it for long agent runs and `/build` cycles that span 30+ minutes. Use `cache_control: { type: "ephemeral", ttl: "1h" }` when supported.

## How to measure

The Anthropic API returns `usage.cache_creation_input_tokens` and `usage.cache_read_input_tokens` on every response. Log them. A healthy framework session should show **>70% cache read ratio on input tokens after the first few turns**. If you're below that, the structure above is being violated somewhere.

## Cross-reference

- See [token-budgets.md](token-budgets.md) for per-agent budgets that complement caching.
- See [context-compaction.md](context-compaction.md) — compaction reduces the size of the cached prefix; both compose.
