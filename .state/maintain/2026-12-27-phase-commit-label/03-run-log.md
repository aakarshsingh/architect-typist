# Run log: phase commit label

Newest first.

## 2026-12-27

- **Repeat test, Opus 5.6:** the fixture gained the app plan's "Commit
  only when you ask" rule and its plain history. 8.1.0 dropped the
  label in 4 of 4 runs. The new text kept it in all 3 runs that
  committed. The fourth new run tried the right label, but a
  permission prompt blocked the commit. No run got past phase 1. The
  two read in full, `new1` and `old1`, had hit the spend limit.
- **First test:** "No prefix scheme" in `conventions.md`. On Opus 5.6
  and Sonnet 5.6, `drive` ran two phases, `execute` committed a third,
  and a later fix followed. All eight commits had the label. The 8.1.0
  control on Opus had it too, so this fixture didn't show the failure.
- **`init`:** left the commit style out of a one-commit repo and wrote
  the phase commit line.
- `check-skills.sh` and both plugin validators passed.
- Made the approved edits in four skills, the README,
  `conventions.md`, and both manifests.
