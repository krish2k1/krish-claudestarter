# Self-critique loops

After producing a draft of a high-stakes artifact (spec, plan, ADR, security report), generate a structured critique of that draft *as a separate step*, then revise. Catches issues a single-pass write misses, at the cost of one extra LLM call.

## When it pays off

- **Specs and TSPECs** before approval — critique surfaces missing acceptance criteria, fuzzy non-goals, untested edge cases
- **Plans** before approval — critique surfaces missing tasks, weak acceptance checks, hidden dependencies
- **ADRs** before sealing — critique tests whether alternatives were honestly considered
- **Security reports** before delivery — critique forces specificity on findings

## When it doesn't pay off

- **Mechanical work** (the implementer doing what the plan says) — critique just adds latency
- **Conversational responses** — over-critiqued chat feels stilted
- **Quick lookups** — there's nothing to critique

## The two-step pattern

### Step 1: Generate
The author agent produces the draft normally.

### Step 2: Critique
A *separate* invocation (could be the same agent type, but a fresh prompt) reads the draft and produces a structured critique:

```
CRITIQUE OUTPUT:
  blocking_issues: [<issue>]      # would fail review
  improvements: [<suggestion>]    # not blocking but worth fixing
  strengths: [<thing done well>]  # don't regress these on revision
  verdict: ship | revise | reject
```

If verdict is `revise`, the author runs again with the critique appended to the prompt.

## Why separate steps work better than "double-check your work"

Asking the same agent in the same turn to "now critique your work" tends to surface only what it could see while writing. Splitting the turn — and ideally giving the critic a slightly different framing prompt ("You are reviewing this for blocking issues. Be skeptical.") — produces independent observations.

## Critique prompts that work

For specs:
> CRITIQUE THIS SPEC. FIND: vague acceptance criteria. unstated assumptions. missing user roles. missing failure modes. terminology not in glossary.

For plans:
> CRITIQUE THIS PLAN. FIND: tasks too big (>30min). tasks without acceptance checks. missing dependencies. missing tests. phases that won't merge independently.

For ADRs:
> CRITIQUE THIS ADR. CHECK: ≥2 real alternatives considered. trade-offs honest (not strawmen). consequences include downsides. revisit-conditions stated.

## Cost / quality

One extra LLM call per artifact. For specs and plans — both of which gate weeks of downstream work — this is the highest-value optimisation in the catalog. Plan-critique catches issues that would otherwise cost a build-cycle to discover.

For lower-stakes artifacts, skip it.

## Built into the framework

The `spec-writer`, `architect`, and `planner` agent prompts include a "review with the user" step. Self-critique slots in *before* that — you critique, you revise, *then* you show the user. The user sees fewer false starts.

## Cross-reference

- [structured-outputs.md](structured-outputs.md) — critique outputs benefit from a fixed shape.
- [thinking-budgets.md](thinking-budgets.md) — give critique steps a real thinking budget; that's where they pay off.
