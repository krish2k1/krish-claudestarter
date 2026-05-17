# uat/

User Acceptance Testing artifacts produced by `uat-facilitator`.

## Subdirectories

- `scenarios/UATSCEN-NNN.md` — scenarios derived from the product spec
- `feedback/UAT-NNN.md` — UAT execution report with verdict (SIGNED / REJECTED / CONDITIONAL) and verbatim stakeholder feedback

## Why verbatim feedback matters

The single most valuable artifact in this whole framework is the verbatim feedback section of UAT reports. It is the only place where the *actual user voice* — not the analyst's paraphrase — is captured. Future intakes, retros, and design choices are improved by reading it.

Do not sanitize, paraphrase, or summarise. Capture exactly what was said.

## Sealing

A `signed` UAT is sealed (pre-write hook blocks edits). To reverse a sign-off, the team writes a new requirement, a new spec, and a new UAT.

## Indexing

See `INDEX.md`.
