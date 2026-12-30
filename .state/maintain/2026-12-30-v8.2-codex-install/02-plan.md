# Plan: v8.2 OpenAI Codex install

**Status:** Frozen, approved by the architect on 2026-12-30.

## Objective

Give Codex users a tested install, update, and first-run path.

## Edits

1. **Manifests:** add `.codex-plugin/plugin.json` and
   `.agents/plugins/marketplace.json`. Codex calls the Claude file
   legacy-compatible, so don't depend on it.
2. **README:** Codex section, first run, command form, project
   structure, and the stale `P1` to `P7`.
3. **Cheatsheet and critical-thinking doc:** `$` form and collisions.
4. **`conventions.md`:** new manifests, Codex check, release bump.
5. **Version:** 8.2.0 in all three manifests.
6. **Outside the repo:** a snippet for the website and a short post,
   delivered in chat.

## Verification

- `check-skills.sh`, `claude plugin validate .`, and
  `agy plugin validate --strict .`.
- A clean Codex install shows 21 skills at 8.2.0, and 8.1.1 upgrades.
- A live run needs a Codex sign-in. Without one, the README says so.

## Risk

Low. No skill text changes.
