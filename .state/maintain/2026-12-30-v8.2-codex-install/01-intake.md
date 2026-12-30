# Intake: v8.2 OpenAI Codex install

- **Status:** Frozen, approved by the architect on 2026-12-30.
- **Date:** 2026-12-30
- **Branch:** `main` at `afd2de4`, clean and level with origin
- **Input mode:** Direct conversation
- **Targets:** README, cheatsheet, critical-thinking doc,
  `conventions.md`, plugin manifests. No skill text.

## What the Architect Asked For

An installation guide and flow for OpenAI Codex, because the workflow
is shared publicly and Codex users had no instructions.

## Classification

Docs drift. The skills already work as a Codex plugin.

## Evidence

Tested on Codex CLI 0.180.0 without a sign-in, in a scratch folder:

- v8.1.1 installs from GitHub through `.claude-plugin/` alone, and
  the model sees 21 skills as `architect-typist:<slug>`.
- `marketplace upgrade` also updates the installed plugin, with or
  without a version bump.
- Skill descriptions are left out of the model's list by default.
- `sync-skills.sh` output is found in `.agents/skills/`.
- Codex tells the model to spawn agents only when the user or a skill
  asks. `drive` asks.

## Inference

- `drive` should work on Codex. Not run there.
