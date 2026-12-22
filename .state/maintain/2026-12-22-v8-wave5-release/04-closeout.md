# Closeout: v8 wave 5 communication and release

- **Status:** Complete on Claude. Last wave of v8.
- **Date:** 2026-12-22
- **Branch:** `v8`

## Touched

- **Skills:** `explain`, `artifacts`, `ship`, `maintain`
- **Docs:** `docs/tech-talk/`, `conventions.md`, `evals/README.md`
- **Tests:** `ship-unverified`
- **Version:** 8.0.0 in both manifests

## Key Fixes

- `explain` and `artifacts` no longer contradict the ban on closing
  offers.
- `ship` and `maintain` report BLOCKED when a check is missing.
- The tech-talk matches v8.

## Lessons

- Most ideas about how models communicate didn't reproduce on Opus 5.6
  or Sonnet 5.6. Probe before adding style rules.
- `file_exists` in the eval tool doesn't see files a run left
  unchanged.

## Pending, before PR #2 leaves draft

1. Reinstall the Antigravity plugin: `agy plugin install .`
2. The Gemini runs in the wave 3 and wave 4 closeouts.
3. `evals/run-agy.sh gemini-4-neon-medium ship-unverified`, once

## Residual Risks

- The heading edits are untested on Gemini.
- After merging: tag `v8.0.0` and publish the release. Neither is
  done.

## Recommended Commit Message

v8 - Tune skills for the Claude 5.6 models
