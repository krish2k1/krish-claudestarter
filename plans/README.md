# plans/

Implementation plans produced by the `planner` agent from approved technical specs. One plan per feature, broken into phases and tasks.

## Filename pattern
- `PLAN-NNN.md` — primary plan
- `PLAN-NNN-r2.md`, `PLAN-NNN-r3.md` — revisions when reality forces replanning during `/build`

## Lifecycle

```
draft  →  approved  →  in-progress  →  complete  →  sealed (terminal)
```

- **draft** — being written
- **approved** — user signed off, ready to build
- **in-progress** — `/build` is executing
- **complete** — all tasks checked off
- **sealed** — QA passed, no further edits

## Indexing

See `INDEX.md` for the registry of all plans.
