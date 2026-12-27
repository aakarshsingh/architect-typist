# Closeout: phase commit label

- **Status:** Complete. Commit and push of `v8.1.1` approved by the
  architect on 2026-12-27.
- **Date:** 2026-12-27

## Touched

- **Skills:** `drive`, `execute`, `plan`, `init`
- **Docs and memory:** README, `conventions.md`
- **Version:** 8.1.1 in both manifests

## Key Fixes

- The `Phase N:` label wins over a commit style in `conventions.md` or
  the repo's history. A later fix to a phase reuses the label.
- `init` no longer records a commit style that nothing shows.

## Lessons

- A guess in `conventions.md` becomes a rule for every later skill.
- Run the old version as a control. The first fixture passed on both.

## Residual Risks

- The closer fixture ran on Opus 5.6 only, and only through phase 1.
- Not tested on Antigravity.
- Existing projects keep their old `conventions.md` line. `drive` and
  `execute` now override it.
- Two sample outputs are out of date and weren't in the plan:
  `docs/tech-talk/01-init-output.md` line 39 says "no prefix", and
  `docs/tech-talk/04-plan-output.md` line 30 has the old commit rule.

## Recommended Commit Message

v8.1.1 - Keep the phase label on every phase commit
