# Spec-Driven Development Framework for Claude Code

A starter repository that wraps every stage of building software — from requirement intake through deployment — in a spec-first, log-everything workflow optimized for Claude Code.

## Why this exists

Most teams point Claude at a codebase and let it improvise. That works for one-off changes; it falls apart on real products because:

- **Requirements drift.** What the stakeholder said in week 1 is not what gets built in week 6, and nobody can point to the moment it changed.
- **Decisions evaporate.** "Why did we use Redis here?" becomes an archaeology project two months later.
- **Token cost grows superlinearly.** Every session re-derives the same context from source code because nothing is summarized or persisted.
- **Quality is a vibe.** No explicit QA gate, no UAT, no deployment runbook — just "it worked on my machine."

This framework gives you a disciplined seven-stage workflow with specialised AI agents at each stage, persistent context that compounds across sessions, and an append-only decision log that becomes the source of truth.

## The seven stages

```
  Intake  →  Spec  →  Architect  →  Plan  →  Build  →  QA  →  UAT  →  Deploy
   (1)      (2)        (3)         (4)     (5)      (6)    (7)     (8)
```

Each stage has a dedicated slash command, a specialised subagent, a template, and a logged artifact. You can short-circuit stages for trivial work — but for any feature touching multiple files or stakeholders, run the full chain.

## Quickstart

```bash
# 1. Clone this repo as the seed for your new project
git clone <this-repo-url> my-product && cd my-product
rm -rf .git && git init

# 2. Initialise the project (sets up tech profile, domain glossary, charter)
claude
> /init-project

# 3. Take in your first requirement
> /intake "Build a underwriter Workbench for a workers compensation company"

# 4. Walk the stages
> /spec REQ-001
> /architect SPEC-001
> /plan ARCH-001
> /build PLAN-001
> /qa BUILD-001
> /uat QA-001
> /deploy UAT-001
```

Each command produces an artifact in the matching directory, registers it in the `INDEX.md`, and appends an event to `logs/`.

## Repository layout

```
.
├── CLAUDE.md                 # Root instructions, always loaded
├── .claude/
│   ├── settings.json         # Permissions + hooks (guardrails)
│   ├── agents/               # 10 specialised subagents
│   ├── commands/             # Workflow slash commands
│   └── hooks/                # Automated guardrails
├── context/                  # Curated, persistent project context (token saver)
│   ├── project-charter.md
│   ├── domain-glossary.md
│   ├── tech-profile.md
│   ├── architecture-snapshot.md
│   ├── patterns/
│   └── summaries/
├── requirements/             # Raw + refined requirements
├── specs/                    # Product + technical specs
├── decisions/                # ADR-style decision log
├── plans/                    # Implementation plans (milestones, phases, tasks)
├── qa/                       # Test strategies, plans, reports
├── uat/                      # UAT scenarios, feedback
├── deployment/               # Runbooks, environments, release notes
├── logs/                     # Append-only event log (JSONL)
├── optimisers/               # Token & quality optimisation playbook (caveman, caching, etc.)
└── scripts/                  # Helper scripts
```

## How token usage decreases over time

The framework treats **context as a first-class artifact** that you curate, not something Claude re-derives every session.

1. **CLAUDE.md hierarchy.** Root + per-directory CLAUDE.md files give Claude the right scope without reading everything.
2. **`context/` directory.** A small set of hand-maintained files — charter, glossary, tech profile, architecture snapshot — capture the *why* and *what* without requiring Claude to scan the codebase.
3. **`context/summaries/`.** After each phase, the `context-curator` agent compresses what happened into a few hundred tokens. Future sessions read summaries, not full logs.
4. **Append-only logs.** Decisions, specs, plans are written once and referenced by ID (DEC-001, SPEC-014). Claude resolves the ID only when needed.
5. **Pattern extraction.** Reusable patterns identified during builds are extracted to `context/patterns/` so Claude can recall a pattern instead of re-deriving it.
6. **INDEX.md files.** Every artifact directory has an INDEX so Claude finds what it needs in one read instead of globbing.

Over the life of a product you should see per-session token usage trend *down* as the curated context grows, even as the codebase grows.

## High-end optimisers ([optimisers/](optimisers/))

Twelve documented techniques the framework actively uses:

1. **[Prompt caching](optimisers/prompt-caching.md)** — stable prefixes get cached, -50-90% input cost on cached portion
2. **[Caveman prompting](optimisers/caveman-prompting.md)** — strip articles/politeness on internal comms, -40-60% prompt tokens (`/caveman` to toggle)
3. **[Thinking budgets](optimisers/thinking-budgets.md)** — per-agent extended thinking allocation
4. **[Subagent delegation](optimisers/subagent-delegation.md)** — big derivation in isolated context, small report back
5. **[Context compaction](optimisers/context-compaction.md)** — phase summaries, pattern extraction, ID references
6. **[Parallel execution](optimisers/parallel-execution.md)** — independent tool calls and subagents in one turn
7. **[Structured outputs](optimisers/structured-outputs.md)** — JSON/named-section shapes for parseable agent responses
8. **[Self-critique loops](optimisers/self-critique.md)** — generate→critique→revise on specs, plans, ADRs
9. **[Token budgets per agent](optimisers/token-budgets.md)** — every agent declares its budget in frontmatter
10. **[Few-shot examples](optimisers/few-shot-examples.md)** — when shape is hard to describe in prose
11. **[Reference-by-ID](optimisers/reference-by-id.md)** — `per DEC-0007` over restatement
12. **[Output-style switching](optimisers/output-styles.md)** — caveman / concise / audit / default styles selectable per session

Run `/optimise` to audit which ones are being applied in the current project and get specific recommendations.

## The ten agents

| Agent | When it runs | What it produces |
|---|---|---|
| `domain-expert` | At intake, on demand | Domain framing, glossary entries, edge cases |
| `requirements-analyst` | `/intake` | Refined requirement with acceptance criteria |
| `spec-writer` | `/spec` | Product spec (what + why, not how) |
| `architect` | `/architect` | Technical spec, component design, ADRs |
| `planner` | `/plan` | Phased implementation plan with tasks |
| `implementer` | `/build` | Code + tests + per-task commits |
| `qa-engineer` | `/qa` | Test plan, test execution, defect log |
| `security-reviewer` | `/qa` (parallel) | Security findings, threat notes |
| `uat-facilitator` | `/uat` | UAT scenarios, stakeholder feedback log |
| `context-curator` | After each stage | Updated summaries, pattern extraction |

## Guardrails (hooks + settings)

- **Pre-tool hooks** prevent edits to `decisions/`, `logs/`, or sealed specs without a paired `/decision` invocation.
- **Post-tool hooks** append every meaningful action to `logs/sessions.jsonl`.
- **Permission settings** keep destructive operations behind explicit user approval.

See `.claude/settings.json` and `.claude/hooks/` for the wiring.

## What this framework is NOT

- **Not a project manager.** It produces artifacts, not Gantt charts. Pair with your own PM tool.
- **Not a code generator.** The `implementer` agent writes code, but only against an approved plan tied to an approved spec.
- **Not magic.** If you skip stages, you lose the audit trail and the token savings. The discipline is the point.

## Adapting to your team

- Edit `context/tech-profile.md` once during `/init-project` to teach the framework your stack and conventions.
- Edit agent prompts in `.claude/agents/` to match your domain vocabulary and review standards.
- Add domain-specific experts (e.g. `payments-expert.md`, `compliance-expert.md`) as subagents.

## License

MIT. Use it, fork it, customise it. If you improve it, share back.
