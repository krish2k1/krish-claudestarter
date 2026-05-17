# Reference-by-ID

Every artifact in this framework has a stable ID (`REQ-007`, `SPEC-014`, `DEC-0023`, `PLAN-009`). When one artifact refers to another, it uses the ID — not a restatement, not a paraphrase, not a quoted block. The ID resolves to the artifact only when the reader needs to act on it.

## Why this saves tokens

- A REQ → SPEC → TSPEC → PLAN chain references back to predecessors by ID. Reading the PLAN costs ~3000 tokens. Reading "implements PLAN-009" costs 5.
- Cross-cutting decisions (DEC-0007: we use Zod) get referenced from N specs without re-litigating in each.
- A future session investigating "why did we do X" reads one ADR, not 14 specs that mention X.

## The discipline

When writing an artifact, ask: "is this fact already captured under an ID?" If yes, reference the ID. If no, the artifact either creates the fact (and gets an ID) or it's not worth capturing.

```
# Bad
"As per the spec, the booking can be cancelled up to 24 hours before
the slot, with a 10% fee, and the user receives a notification..."

# Good
"As per SPEC-014 §3.2."
```

## When to expand the reference

Inline expansion is justified when:

- The reader is a stakeholder or new joiner who can't look up IDs
- The expansion is short (≤30 tokens) and reading flow benefits
- The referenced artifact has a status that suggests instability (`draft`, `superseded`)

Otherwise, ID + section number only.

## Reading discipline

When you (Claude) hit a reference like `per DEC-0007`, **do not eagerly read** the referenced artifact unless your current task requires the detail. The reference is a pointer, not an invitation. Reading every reference defeats the whole optimisation.

## How indexes amplify this

Each artifact directory has an `INDEX.md` listing IDs with one-line titles. Reading the INDEX (typically <500 tokens) lets you find the right ID without globbing. Reading one ID then resolves to the specific artifact only if needed.

The pattern is: **INDEX → ID → artifact**, and you stop at the level that answers your question.

## Cross-reference

- [context-compaction.md](context-compaction.md) — IDs are the load-bearing element of compaction.
- [prompt-caching.md](prompt-caching.md) — IDs in artifacts mean cached context stays small.
