# Tech profile

> The codebase's stack, conventions, and rules. Updated when a real new convention emerges from a build — not on every PR.

## Stack

### Language(s) and runtime
- TODO

### Framework(s)
- TODO

### Data store(s)
- TODO

### Auth
- TODO

### Background jobs / queueing
- TODO

### Observability (logs / metrics / traces)
- TODO

### CI / CD
- TODO

### Hosting / deploy target
- TODO

## Conventions

### Naming
- TODO: e.g., "Files kebab-case, types PascalCase, vars camelCase"

### Directory layout
- TODO: link to or summarise the canonical layout

### Validation
- TODO: e.g., "Always validate at API boundary with Zod. No `as` casts past the boundary."

### Error handling
- TODO: e.g., "Throw typed errors; map to HTTP status at controller layer."

### Testing
- TODO: e.g., "Vitest for unit, Playwright for E2E. Aim for tests that fail meaningfully — coverage % is not a target."

### Logging
- TODO: e.g., "Structured JSON via pino. Never log secrets, full PII, or session tokens."

### Migrations
- TODO: e.g., "Prisma migrations. One migration per PR. Reversibility documented in PR description."

## Banned patterns

> Things we've ruled out, with the reason. New banned patterns get an ADR explaining why.

- TODO: e.g., "No raw SQL outside `db/sql/` — must go through the query builder." — see DEC-XXX

## Preferred patterns

> Idioms we've adopted, with examples.

- TODO: e.g., "Use Zod parse at API boundaries, not type assertions." — see `context/patterns/boundary-validation.md`

## Dependency policy

- **New dependencies require an ADR.** No drive-by `npm install`.
- **Prefer the boring choice.** A library we've used before, with active maintenance and a sensible licence, beats the trendy one.
- **Lockfile is committed.** Always.

## Performance baselines

- TODO: e.g., "API p95 < 300ms. UI initial render < 1.5s on a mid-range mobile."
