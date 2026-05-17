# Few-shot examples

When an instruction is hard to write in prose, give the agent 1-2 examples of the desired output shape. Examples beat instructions on anything shape-sensitive: ADRs, plan tasks, structured reports, code style.

## When examples beat prose

- **Output shape is conventional but not obvious** (a particular ADR layout, a specific code style)
- **The "right" answer has texture** that's easier to *show* than describe
- **Multiple valid shapes exist** and you want a specific one
- **The instruction would be longer than the example**

## When prose beats examples

- **The rule is simple** ("return a number")
- **Examples would over-specify** ("here's exactly how I want it" suppresses good variants)
- **The agent has the convention in its training** (most idiomatic code)

## How many examples

- **One** — usually enough if the shape is regular
- **Two** — when you want to show the dimension of variation (a "good" and a "good, simpler")
- **Three+** — rarely worth it; you're paying tokens for diminishing return

## Pattern: example-block in the agent prompt

Inside an agent prompt:

```
EXAMPLE OUTPUT:

  ## Verdict
  PASS

  ## Findings
  - F1: Login form does not show error for invalid credentials (severity: high)
  - F2: Logout button overlaps on mobile <375px (severity: low)

  ## Recommendation
  Hold for F1 fix.

NOW PRODUCE YOUR OUTPUT IN THE SAME SHAPE.
```

That's all. The model anchors on the example.

## Pattern: golden examples in patterns/

For code patterns, the canonical example lives in `context/patterns/<name>.md`. Agents reference it instead of carrying the example in their prompt:

```
USE PATTERN: context/patterns/boundary-validation.md
```

The agent reads the file once (cache hit thereafter) and matches the shape.

## Anti-patterns

- **Three examples that are nearly identical** — wasted tokens, no extra signal.
- **An example that subtly contradicts your prose instructions** — the example wins, every time. Audit examples for consistency with the prose.
- **Examples drawn from the codebase without curating** — bug or legacy code in the example becomes the agent's new normal.

## Cross-reference

- `context/patterns/` — where canonical examples live for code shapes.
- [structured-outputs.md](structured-outputs.md) — examples + structured-output instructions compose.
