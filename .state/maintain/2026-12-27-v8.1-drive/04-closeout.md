# Closeout: v8.1 drive

- **Status:** Complete. Commit, merge, and release approved by the
  architect on 2026-12-27.
- **Date:** 2026-12-27
- **Branch:** `v8.1`

## Touched

- **New skill:** `drive`, slot P8
- **Skills:** `execute`, `plan`, `pivot`, `ship`
- **Docs:** README, cheatsheet, two tech-talk files, `MIGRATING.md`,
  `conventions.md`, `evals/README.md`
- **Tests:** `drive-range`, `drive-divergence`, `drive-manual-check`,
  `drive-small-fix`
- **Version:** 8.1.0 in both manifests

## Key Fixes

- An approved range runs phase by phase, with a fresh agent, a second
  check, a commit, and a full report for each.
- It stops for the architect on a failure, a divergence, a design
  decision, the 3-Strike Rule, or manual work.
- It adds a small missing file itself and says so.

## Lessons

- Read the live stream before rewording a rule a third time. The
  missing reports were a display limit, not a wording problem.
- A test folder needs a commit, or its prompt has to say to run
  without one.

## Residual Risks

- On Antigravity, commits and real test commands are untested, and so
  is an interactive session. The runs there were headless.
- The interactive Claude Code terminal wasn't driven directly. The
  reports were read from headless transcripts.
- Eight phases ran with tiny phases. A long run of large ones is
  untested.
- A continued agent may ask again for permissions it already had.

## After Merging

- Tag `v8.1.0` and publish the release.
- Reinstall the Antigravity plugin: `agy plugin install .`

## Recommended Commit Message

v8.1 - Add drive, run a range of phases with one approval
