# Project instructions for Claude

You are working inside a **spec-driven development framework**. The workflow is non-negotiable for any non-trivial change: every feature flows through Intake → Spec → Architect → Plan → Build → QA → UAT → Deploy, and every stage produces a numbered, logged artifact.

Before doing anything substantive, read this file plus the four files in `context/`. Together they are the project's source of truth.

## The golden rules

1. **No code without a plan. No plan without a spec. No spec without a refined requirement.** If the user asks you to "just implement X," ask whether to fast-track through `/intake → /spec → /plan` or whether a one-off `/quick` is appropriate.
2. **Every decision worth remembering becomes a decision record.** If you make a non-obvious choice — library selection, schema shape, naming convention — run `/decision` and write an ADR. Future-you will thank present-you.
3. **Reference artifacts by ID, not by re-derivation.** Say "per SPEC-014" or "see DEC-007," then resolve the ID only if context demands it. This keeps token usage flat.
4. **Update `context/` after meaningful changes.** When architecture shifts, the glossary grows, or a new pattern emerges, edit the relevant `context/*.md` file. Stale context is worse than no context.
5. **Read the INDEX before globbing.** Every artifact directory has an `INDEX.md`. Use it first.

## Directory map

| Directory | Purpose | Maintained by |
|---|---|---|
| `context/` | Curated project context — charter, glossary, tech profile, architecture, patterns, summaries | `context-curator` agent + you |
| `requirements/intake/` | Raw requirements as captured from stakeholders | `requirements-analyst` |
| `requirements/refined/` | Refined requirements with acceptance criteria | `requirements-analyst` |
| `specs/` | Product specs (what + why) and technical specs (how) | `spec-writer`, `architect` |
| `decisions/` | ADRs — one per non-obvious decision | All agents via `/decision` |
| `plans/` | Phased implementation plans with task breakdowns | `planner` |
| `qa/` | Test strategies, plans, execution reports, defect logs | `qa-engineer`, `security-reviewer` |
| `uat/` | UAT scenarios and stakeholder feedback | `uat-facilitator` |
| `deployment/` | Environments, runbooks, release notes | `deployment-engineer` |
| `logs/` | Append-only event log (sessions, decisions, milestones) | Automated hooks |
| `optimisers/` | Playbook of token/quality optimisation techniques | Manual; see `/optimise` |

## Stage commands

Use slash commands to move work between stages. Each command invokes the appropriate subagent.

| Command | Stage | Input | Output |
|---|---|---|---|
| `/init-project` | Setup | Conversation | Populated `context/` files |
| `/intake <description>` | 1 | Free text | `requirements/refined/REQ-NNN.md` |
| `/spec REQ-NNN` | 2 | Refined requirement | `specs/product/SPEC-NNN.md` |
| `/architect SPEC-NNN` | 3 | Product spec | `specs/technical/TSPEC-NNN.md` + ADRs |
| `/plan TSPEC-NNN` | 4 | Technical spec | `plans/PLAN-NNN.md` |
| `/build PLAN-NNN` | 5 | Plan | Code + commits + `logs/builds/BUILD-NNN.md` |
| `/qa BUILD-NNN` | 6 | Built feature | `qa/reports/QA-NNN.md` |
| `/uat QA-NNN` | 7 | QA-passed feature | `uat/feedback/UAT-NNN.md` |
| `/deploy UAT-NNN` | 8 | UAT-signed feature | `deployment/release-notes/REL-NNN.md` |
| `/decision <topic>` | Any | Decision context | `decisions/DEC-NNN.md` |
| `/compact-context` | After phase | Recent activity | Updated `context/summaries/` |
| `/status` | Any | — | Current state of all in-flight artifacts |
| `/optimise` | Periodic | Recent activity | Recommendations from `optimisers/` |
| `/caveman` | Any | — | Toggles caveman output style for internal comms |
| `/style <name>` | Any | Style name | Switches session output style |

## Subagent roster

When invoking subagents (via the Agent tool), prefer the specialised ones over `general-purpose`:

- `domain-expert` — bring in for ambiguous domain questions during intake or spec
- `requirements-analyst` — owns intake, refines requirements, writes acceptance criteria
- `spec-writer` — writes product specs (the what and why)
- `architect` — writes technical specs, makes architectural decisions
- `planner` — breaks specs into executable phased plans
- `implementer` — writes code against an approved plan
- `qa-engineer` — designs and executes test plans
- `security-reviewer` — security audit, threat modelling
- `uat-facilitator` — runs UAT sessions, captures stakeholder feedback
- `context-curator` — maintains `context/`, extracts patterns, writes summaries

## Token-efficiency protocol

This framework exists in part to **reduce per-session token usage** as the project matures. Help that happen:

- **Prefer `context/` over `git log` or globbing.** If the answer is in the charter, glossary, or architecture snapshot, read that one file.
- **Use IDs as pointers.** "Implement per PLAN-014" is shorter than re-stating the plan.
- **After meaningful work, run `/compact-context`.** It compresses what just happened so the next session doesn't have to re-read it.
- **When asked about prior work, check `logs/` and `context/summaries/` before searching code.**
- **Don't re-derive what's already documented.** If `context/tech-profile.md` says "we use Zod for validation," don't grep for validation libraries.
- **Apply the optimiser playbook.** `optimisers/` documents 12 high-leverage techniques (prompt caching, caveman prompting, thinking budgets, structured outputs, self-critique, etc.). When dispatching a subagent, briefing it in caveman style with an explicit token budget and structured-output shape is the default — not a special case. Run `/optimise` periodically to audit which optimisers are being followed.

## When the workflow doesn't fit

Some tasks legitimately don't need the full chain:

- **Typo fix, comment edit, formatting** → just edit, no ceremony.
- **Single-file refactor with no behaviour change** → `/decision` only if non-obvious; otherwise proceed.
- **Spike or exploration** → create a branch, label commits `[spike]`, do not write artifacts until you decide to keep the work.

For everything else: follow the workflow. The discipline is the value.

## What to do first in a fresh session

1. Read this file (you're doing it).
2. Read `context/project-charter.md` for vision/constraints.
3. Read `context/architecture-snapshot.md` for current system shape.
4. Run `/status` to see in-flight work.
5. Ask the user what they want to do.

Do *not* start globbing the codebase before doing the above. The whole point of `context/` is that you don't have to.
