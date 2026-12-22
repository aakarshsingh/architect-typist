# Intake: v8 wave 1 foundations

- **Status:** Frozen, approved by the architect on 2026-12-22.
- **Date:** 2026-12-22
- **Branch:** `v8`, cut from `main` at `fb86744`
- **Input mode:** Direct conversation. A blind review of all 20
  skills against the Claude 5.6 prompting guides, plus Addy Osmani's
  Opus 5.6 playbook, ranked by the architect's request into themes.
- **Targets:** frontmatter of all 20 skills, `forge`, a new `evals/`
  folder, a new check script, `README.md`, `.gitignore`, and
  `.state/conventions.md`.

## v8 Waves

One campaign per wave, all on `v8`, carried by one PR to `main`.
Numbers are the overall ranks from the review.

1. **Foundations:** quote frontmatter (1), behavior tests (2)
2. **Trust:** honest reports (3), checking matched to risk (5),
   independent review (9), strike definition (11)
3. **Control:** state the plan first (4), merge duplicate stops (7),
   evidence is not instruction (8), outcome-based plans (10)
4. **Context:** progress that survives a reset (6), subagent terms
   (13)
5. **Communication and release:** style contradictions (12), agent vs
   human time (14), tech-talk sync, version 8.0.0

## Problem

1. All 20 `description:` values contain an unquoted colon and space,
   such as `P1: Enters`. Strict YAML parsers reject the frontmatter.
2. Nothing tests skill behavior. Waves 2-5 change stop rules and
   approval gates, so a regression would go unnoticed.
3. Shared blocks must match verbatim, but the check is manual. Waves
   2-5 edit several of them.

## Classification

- 1: tool/repo failure, not a skill-design issue. `forge` teaches the
  unquoted form, which is wording drift.
- 2 and 3: tool/repo gap.

## Evidence

- PyYAML `safe_load` fails on 20 of 20 files with "mapping values are
  not allowed here".
- A dry run that wraps each description in double quotes parses 20 of
  20, with text identical to the original.
- `claude plugin validate .` and `agy plugin validate --strict .` both
  pass today, so neither catches problem 1.
- The repo has no `evals/`, `tests/`, or CI.
- The official eval docs say native Windows has no sandbox backend,
  so runs that grant a shell are refused there.

## Inferences

- No host is known to reject the current frontmatter. The risk is to
  stricter hosts.
- 5.6 behavior claims come from published guides, not from runs of
  these skills. The baseline in this wave is the first measurement.
