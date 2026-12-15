# Closeout: v7 wave 4 release

- **Status:** READY, pending commit approval.
- **Date:** 2026-12-15
- **Branch:** `release/v7`

## Touched

- Skills: none.
- Docs: `docs/tech-talk/` (01, 04, 05, 06, 07, 09, 10, 11, README),
  `README.md`.
- Manifests: `.claude-plugin/plugin.json` and
  `.antigravity-plugin/plugin.json` at `7.0.0`.
- Memory: this campaign folder.

## Key Fixes

- The tech-talk walkthrough now demonstrates v7 behavior: `Manual:`
  checks handed to the architect, verification ticks, `ship`'s plan
  gate, skill-owned `resume.md` cleanup, the `Amend:` template, and
  `roadmap`'s local-or-publish choice with `Epic:`, `Published`, and
  dependency rewriting.
- Antigravity users now have documented update steps alongside
  Claude Code's.

## Residual Risks

- `agy plugin install` over an existing install is inferred to
  replace it from the local `7.0.0` install, not tested in a clean
  environment.
- Merge, `v7.0.0` tag, and GitHub release remain open on PR #1.

## Recommended Commit Message

```text
v7.0.0 - Sync tech-talk with v7 contracts, document agy updates

- Show v7 behavior in the tech-talk walkthrough: Manual checks
  handed to the architect, verification ticks, ship's plan gate,
  skill-owned resume.md cleanup, the Amend template, and roadmap's
  local-or-publish choice with Epic, Published, and dependency
  rewriting
- Document updating the Antigravity plugin by reinstalling from the
  clone
- Bump both plugin manifests to 7.0.0
- Record the wave 4 maintain campaign
```
