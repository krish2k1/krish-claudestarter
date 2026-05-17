# Architecture snapshot

> The current shape of the system. Updated when a phase changes the architecture meaningfully — not on incremental work within a component.

## At a glance

```
TODO: ASCII or mermaid diagram of the system as it exists today.
Example:

  ┌──────────┐    ┌──────────┐    ┌──────────┐
  │  Client  │───>│   API    │───>│    DB    │
  └──────────┘    └──────────┘    └──────────┘
                       │
                       v
                  ┌──────────┐
                  │ Worker   │
                  └──────────┘
```

## Components

### TODO: <Component name>
- **Responsibility:** TODO
- **Owns:** TODO (data, contracts)
- **Calls:** TODO (other components, external services)
- **Called by:** TODO

## Data flow (happy path)

1. TODO
2. TODO

## Cross-cutting

### Authn / authz
- TODO

### Observability
- TODO

### Config & secrets
- TODO

## Known constraints

- TODO: e.g., "Single Postgres instance; no sharding planned in this milestone."

## Recent architectural changes

| Date | Change | ADR | Summary |
|---|---|---|---|
| TODO | | | |

> When the architecture snapshot changes, append a row here so a reader can trace evolution.

## How to update this file

- Triggered by `/compact-context` after a phase that changes shape
- Or manually by the `context-curator` agent on observation
- Don't update for purely additive within-component work — that's noise
