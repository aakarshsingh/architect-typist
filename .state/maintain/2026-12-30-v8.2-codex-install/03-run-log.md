# Run Log: v8.2 OpenAI Codex install

Newest first.

## 2026-12-30: Checks

- `check-skills.sh`: 21 skills OK. `claude plugin validate .` and
  `agy plugin validate --strict .` passed.
- Clean Codex install of the working tree: 8.2.0, 21 skills, and the
  display metadata read back correctly.
- An installed 8.1.1 moved to 8.2.0 with `marketplace upgrade`. The
  marketplace switched to the new `.agents/plugins/` file by itself.

## 2026-12-30: Edits

- Added both Codex manifests, updated the docs, and set version 8.2.0
  in three manifests.
- Left out a claim that plugins don't work in the Codex IDE extension.
  It came from a page summary and couldn't be confirmed.
