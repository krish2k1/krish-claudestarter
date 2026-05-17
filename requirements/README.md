# requirements/

Two-stage requirements pipeline.

## Subdirectories

- `intake/` — raw input from stakeholders, saved verbatim. Filename pattern: `RAW-NNN.md`. Never edit a raw intake after capture.
- `refined/` — structured requirements with acceptance criteria. Filename pattern: `REQ-NNN.md`. Produced by `requirements-analyst` via `/intake`.

## Lifecycle

```
raw text  →  RAW-NNN  →  REQ-NNN (refined)  →  REQ-NNN (in-spec)  →  REQ-NNN (superseded)
```

A requirement is `superseded` (terminal) when a later requirement replaces it. It is `in-spec` once a SPEC references it. Otherwise `refined`.

## Indexing

See `INDEX.md` for the registry of all REQs. The `requirements-analyst` agent updates this file on each `/intake`.

## What goes in vs what doesn't

✔ Feature requests
✔ Defects filed by QA or UAT
✔ Compliance / security requests
✔ Tech-debt items that warrant the workflow

✘ Idle ideas (use a todo, not a REQ)
✘ Implementation tasks (those live in PLANs)
