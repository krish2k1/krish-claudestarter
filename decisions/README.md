# decisions/

Architectural Decision Records (ADRs). One file per decision, numbered sequentially: `DEC-0001.md`, `DEC-0002.md`, etc.

## What belongs here

A non-obvious choice that future-you (or a new team member) might revisit. Examples:

- Choosing a library or framework
- Picking a data model shape
- Sync vs async, push vs pull
- Naming conventions worth enforcing
- Buy vs build
- Trade-off between consistency, latency, and cost

If a choice is obvious ("we use the language's standard string library") it does not need an ADR.

## What doesn't belong here

- Implementation details that don't constrain the future
- Stylistic preferences without rationale
- Decisions that are really specs (use `/spec` instead)

## Lifecycle

```
proposed  →  accepted   →  superseded (terminal, when later DEC replaces)
   \
    → rejected (terminal, with rationale)
```

- **proposed** — drafted, awaiting confirmation
- **accepted** — confirmed by the user; sealed (cannot edit)
- **rejected** — explicitly considered and chose not to do this
- **superseded** — a later DEC reverses or replaces this one

## Sealing

`accepted` and `superseded` ADRs are sealed — the pre-write hook blocks edits. To change an accepted decision, write a new ADR that supersedes it and update the old one's status (using `/decision` to record the supersession itself).

## Indexing

`INDEX.md` lists every ADR with its status and topic. Reading the INDEX should give a sense of the project's architectural shape over time.

## Template

Use `_template.md` (copy + fill).
