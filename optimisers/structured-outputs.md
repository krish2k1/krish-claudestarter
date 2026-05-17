# Structured outputs

Free-text outputs are ambiguous to parse and inconsistent in shape. Constrain the output to a known structure (JSON, table, fenced section with named fields) and the downstream agent / script consuming it works reliably without retries.

## When to constrain

- **Output will be parsed by another agent** (e.g., the orchestrator reads a subagent's report)
- **Output feeds a script** (e.g., the hook needs a `path` field)
- **Output is one of N enum values** (e.g., verdict: PASS / FAIL / PASS-WITH-DEFECTS)
- **Output needs to be diffed across runs** for consistency

## When NOT to constrain

- **Output is for a human reader** who values nuance
- **Output is verbatim feedback** (e.g., UAT stakeholder words — never restructure those)
- **Output is exploratory analysis** where the shape isn't known upfront

## Three levels of structure

### Level 1: Named sections (lightest)

```markdown
## Verdict
PASS

## Findings
- F1: ...
- F2: ...

## Recommendation
<sentence>
```

Easy for humans, parseable with regex. Default for QA / UAT / security reports.

### Level 2: Fenced JSON inside markdown

```markdown
The verdict is PASS.

```json
{
  "verdict": "PASS",
  "findings": [{"id": "F1", "severity": "low"}],
  "recommendation": "promote-to-uat"
}
```
```

Used when the output goes to both a human and a script. The JSON is the machine-readable truth; the prose is the human reading.

### Level 3: Pure tool-use response

When dispatching a subagent whose only job is to produce a structured object, instruct it to call a tool whose schema is the output shape. The "tool" can be a no-op confirmation — its value is the schema enforcement.

This is the strongest constraint. Use for outputs that *must* parse.

## How to instruct

Caveman style, explicit shape:

```
OUTPUT FORMAT:
  status: PASS | FAIL | DEFERRED
  defects: list of objects { id: string, severity: critical|high|medium|low }
  notes: string ≤200 chars
NO PROSE OUTSIDE FORMAT.
```

The "NO PROSE OUTSIDE FORMAT" line is the discipline. Without it, models often add preamble.

## Validate at the orchestrator

If you've asked for a structured output and got prose, don't paper over it — surface the failure. Either the prompt was unclear (fix it) or the model genuinely couldn't comply (escalate). Silently parsing partial structure encourages drift.

## Cross-reference

- [caveman-prompting.md](caveman-prompting.md) — caveman style pairs perfectly with structured-output instructions.
- [self-critique.md](self-critique.md) — self-critique outputs benefit from a fixed shape ("ISSUES:", "FIXES:", "VERDICT:").
