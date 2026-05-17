# deployment/

Deployment artifacts produced by `deployment-engineer`.

## Files & subdirectories

- `environments.md` — per-environment description (dev, staging, production, etc.)
- `runbooks/RUN-NNN.md` — one runbook per deploy; written *before* the deploy
- `release-notes/REL-NNN.md` — one release note per deploy; written *after*
- `INDEX.md` — registry

## Discipline

- **Runbook before action.** Never deploy without a written runbook. Never write the runbook after the fact.
- **Rollback before forward motion.** Every runbook has a tested rollback section.
- **Release notes are external comms.** Plain English. No jargon. No commit hashes (those live in the runbook).

## Environments

`environments.md` is the source of truth for what environments exist, who has access, and what the promotion flow is. Keep it current.
