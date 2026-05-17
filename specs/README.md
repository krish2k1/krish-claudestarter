# specs/

Two kinds of specifications:

- `product/SPEC-NNN.md` — what the feature does and why (user-facing, behaviour, acceptance criteria). Owned by `spec-writer`.
- `technical/TSPEC-NNN.md` — how the feature is built (components, data, contracts, decisions). Owned by `architect`.

A product spec is the contract between stakeholders and the team. A technical spec is the contract between the architect and the implementers.

## Lifecycle

```
draft  →  approved  →  sealed       (terminal)
   \           \
    \           → superseded         (terminal, when a new spec replaces it)
     \
      → superseded
```

- **draft** — being written or revised; freely editable
- **approved** — stakeholders / architects have signed off; edits require explicit user action
- **sealed** — locked; cannot be edited (enforced by pre-write hook); supersede instead
- **superseded** — a later spec replaces this one

## When to seal

- Seal the product SPEC after `/architect` produces and approves the TSPEC.
- Seal the TSPEC after `/plan` produces and approves the PLAN.

## Indexing

`INDEX.md` lists every spec with its status, the requirement it implements, and the technical spec / plan that descend from it.
