# logs/

Append-only event log of everything that happens inside the framework. Two formats:

- `sessions.jsonl` — one JSON object per line, written by the post-tool and stop hooks. Machine-readable.
- `builds/BUILD-NNN.md` — human-readable build log for one execution of a PLAN. Written by `/build`.

## Why logs

- **Audit.** Who built what, when, in response to which decision.
- **Token budget tracking.** A reader can scan `sessions.jsonl` and see whether activity is concentrated in source code (expensive) or in `context/` and `summaries/` (cheap). When the latter dominates, your curation is paying off.
- **Retro material.** What surprised us last quarter? Logs + summaries answer that without re-reading the code.

## `sessions.jsonl` schema

```jsonl
{"ts":"2026-05-17T14:23:01Z","tool":"Write","category":"spec","path":"specs/product/SPEC-007.md"}
{"ts":"2026-05-17T14:24:11Z","tool":"Edit","category":"plan","path":"plans/PLAN-007.md"}
{"ts":"2026-05-17T14:24:33Z","event":"session_end"}
{"ts":"2026-05-17T15:01:02Z","event":"context_compacted","files_updated":["context/architecture-snapshot.md"],"patterns_added":1,"tokens_saved_estimate":3200}
```

Categories: `context`, `requirement`, `spec`, `decision`, `plan`, `qa`, `uat`, `deployment`, `other`.

## Build log format

See `builds/BUILD-NNN.md` files. Header per build session, then one entry per task with: time started, time finished, files changed, commit hash, acceptance result. Any stop conditions written verbatim.

## Rotation

- `sessions.jsonl` is append-only and not rotated by the framework. If it grows uncomfortable, archive by year: `mv sessions.jsonl sessions-2026.jsonl`.
- Build logs are kept indefinitely. They're cheap (text) and irreplaceable (audit).

## Privacy

- The hook log captures *paths* and *categories*, not file contents. No code, no spec text, no stakeholder feedback ends up in `sessions.jsonl`.
- Build logs may quote acceptance results — keep PII out of test data or you'll keep PII in build logs.
