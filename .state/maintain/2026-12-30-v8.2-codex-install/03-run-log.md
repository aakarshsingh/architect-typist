# Run Log: v8.2 OpenAI Codex install

Newest first.

## 2026-12-30: For a future release

- **Aliases, held by the architect:** `/atfast`-style shortcuts for the
  seven names Claude Code takes: `init`, `plan`, `design`, `review`,
  `fast`, `artifacts`, `ship`. Claude Code has no alias setting. A
  small personal skill with `disable-model-invocation: true` that runs
  the real skill works. `/atorient` was tested, and an `$atorient`
  skill also worked in Codex.
- **`drive` on Codex:** the skill has a fallback for tools that don't
  wake it, but the model didn't choose it. Reword it so users don't
  need the extra sentence. Check the interactive CLI first.

## 2026-12-30: Live Codex runs, signed in

- Two-phase `drive`, first try: started Phase 1, ended its turn, and
  `codex exec` exited with nothing built.
- Second try, with "Wait for each agent in the same turn": both phases
  completed, rechecked, and committed in 221 seconds.
- `init` wrote `conventions.md`. It asked two questions, got no reply
  in a headless run, and recorded them as defaults.
- With the Windows sandbox not set up, commands were refused and
  `drive` stopped honestly. The `unelevated` sandbox worked, but it
  blocks `node --test` from starting child processes. The test project
  used `--test-isolation=none`, and `.git` was made writable.

## 2026-12-30: README and cheatsheet pass, approved by the architect

- One table per doc shows what to type in each tool. Everything else
  uses plain skill names. Claude Code takes seven of our short names,
  and its `/ship` commits and pushes.
- Checked in Antigravity and Codex: only the full name loads a skill.
- Added the clone step, the order after `scope`, `init` once per repo,
  matching `.state/` tables, and top links.

## 2026-12-30: Added after closeout

- Approved by the architect. README: Antigravity installs and updates
  from the GitHub URL. Tested with `agy` 1.6.4 in a separate profile:
  8.1.1 from `main`, then 8.2.0 from the branch replaced it.
- `agents/openai.yaml` per skill: not added, open question for the
  architect. It is optional and mostly display metadata. All 21
  skills load in Codex without it.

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
