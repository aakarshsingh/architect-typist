# Closeout: v8.2 OpenAI Codex install

- **Status:** Complete. Commit, push, and pull request approved by the
  architect on 2026-12-30.
- **Date:** 2026-12-30

## Touched

- **New:** `.codex-plugin/plugin.json`,
  `.agents/plugins/marketplace.json`
- **Docs:** README, cheatsheet, critical-thinking doc,
  `conventions.md`
- **Skills:** none
- **Version:** 8.2.0 in all three manifests

## Key Fixes

- Codex users have install, update, and first-run steps.
- The docs explain the `$` form and the built-in name collisions.
- The README said pipeline slots end at `P7`. They end at `P8`.

## Residual Risks

- No skill has run on a Codex model. That needs a sign-in. `drive` is
  the main unknown, because it spawns agents.
- The `$` form comes from the Codex docs and the names Codex lists.
  It wasn't typed in an interactive session.
- Tested on Windows with Codex CLI 0.180.0 only. The desktop app and
  the IDE extension are untested.

## After Merging

- Tag `v8.2.0` and publish the release.
- Reinstall the Antigravity plugin: `agy plugin install .`
- Run `init`, then `drive` on two phases in Codex, and update the
  README's testing note.

## Recommended Commit Message

v8.2: Add OpenAI Codex plugin and install guide
