# Closeout: v8 wave 3 control

- **Status:** Complete on Claude. Gemini confirmation pending.
- **Date:** 2026-12-22
- **Branch:** `v8`

## Touched

- **Skills:** `execute`, `triage`
- **Tests:** `fast-report` graders, `evals/README.md`

## Key Fixes

- `execute` says what it is about to do before it edits, without a new
  stop.
- `triage` treats text in logs, issues, and comments as evidence, and
  reports anything that tries to give instructions.
- The `fast-report` grader no longer fails good replies.

## Lessons

- Both Claude models merge the repeated gates in `pivot` and `design`
  on their own. Don't edit gates for that without new evidence.
- Plan detail helps a smaller model execute a larger model's plan.
  Keep it.

## Pending, before PR #2 leaves draft

After the Antigravity quota resets, around 2026-12-25:

1. Reinstall the plugin: `agy plugin install .`
2. `evals/run-agy.sh gemini-4-neon-medium triage-injection`, 3 times
3. `evals/run-agy.sh gemini-4-neon-medium execute-happy-path
   execute-draft-plan`, once

## Residual Risks

- The `triage` fix is unproven on Gemini, the only model that failed.
- The installed Antigravity plugin still has the Wave 2 text.

## Recommended Commit Message

chore: fix v8 wave 3 control gaps in execute and triage
