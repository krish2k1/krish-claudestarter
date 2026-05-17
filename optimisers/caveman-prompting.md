# Caveman prompting

A prompt style that strips articles, modifiers, politeness, and filler. All caps for emphasis. Imperative voice. Short clauses. Cuts prompt tokens 40-60% with no measurable quality loss on instruction-following tasks — and often *improves* compliance because there's less for the model to misread.

## When to use

- **Agent-to-agent prompts.** The orchestrator dispatching a subagent. No human reads it.
- **Repeated internal instructions.** Loops, checklists, per-task task descriptions in PLANs.
- **Tool-call wrappers.** When you're scripting `Agent({prompt: ...})` programmatically.
- **High-iteration contexts** where you call the same shape of prompt 20+ times per session.

## When NOT to use

- **Output to the user.** They want grammar.
- **Specs, ADRs, release notes.** These are durable artifacts that future humans read.
- **Subtle reasoning prompts** where the model needs to feel the nuance. Caveman is for clarity, not depth.
- **Anything stakeholder-facing.**

## The transformation

### Polite (108 tokens)
```
Could you please read the file at the given path, look through it for all the
function definitions, and then write back a list of just the function names?
Please make sure you only include actual function definitions, not function
calls or references. The output should be one function name per line, with
no extra commentary.
```

### Caveman (38 tokens)
```
READ FILE AT PATH.
FIND FUNCTION DEFINITIONS. NOT CALLS. NOT REFERENCES.
OUTPUT: ONE FUNCTION NAME PER LINE.
NO COMMENTARY.
```

Same instruction. 65% fewer tokens. Higher compliance — the polite version is easier to skim past the constraint ("not calls or references").

## Rules of the style

1. **Drop articles** ("the", "a", "an") unless ambiguity would result.
2. **Drop politeness** ("please", "could you", "if you don't mind").
3. **Imperative verbs only.** "Read." not "I want you to read."
4. **One clause per line.** Newlines are free; commas are not.
5. **ALL CAPS for hard constraints.** "MUST." "NEVER." "STOP IF."
6. **Bullet lists over prose** when you have 3+ items.
7. **No "I", no "you" pronouns** unless needed for role disambiguation.
8. **No throat-clearing.** Skip "First, let's...", "Now we need to..."
9. **No restating what was just said.** Forward motion only.
10. **No politeness in failure handling.** "ON ERROR: STOP. REPORT." not "If you encounter any issues, please pause and let me know what happened."

## Caveman template for dispatching a subagent

```
ROLE: <agent-name>
TASK: <one-line imperative>
INPUTS:
  - <id or path>
  - <id or path>
OUTPUTS:
  - <artifact path or "report back">
CONSTRAINTS:
  - <hard rule>
  - <hard rule>
STOP IF:
  - <stop condition>
  - <stop condition>
REPORT: <expected return shape, ≤N tokens>
```

That's it. Every subagent dispatch in this framework can fit that template.

## Quality myth

People assume caveman prompts produce caveman *outputs*. They don't. The model writes in whatever style the *output instruction* requests. A caveman prompt that ends `REPORT: PROFESSIONAL TONE, 2 PARAGRAPHS, NO BULLETS.` gets you a professional 2-paragraph output. Instruction style and output style are decoupled.

## Anti-pattern: caveman for stakeholders

Never use caveman style in artifacts a stakeholder reads (specs, release notes, UAT reports, conversation messages). It signals carelessness regardless of how efficient it is. Caveman is *internal* — agent-to-agent, orchestrator-to-subagent, build-task-to-implementer.

## How to switch

This framework supports an output-style switch via `.claude/output-styles/`. To make the current session use caveman style for internal dispatches, run `/caveman`. To revert, run `/caveman off` or restart the session.

## Cross-reference

- Pair with [token-budgets.md](token-budgets.md) for compounding effect.
- Pair with [structured-outputs.md](structured-outputs.md) to also constrain the *shape* of the response.
