# Run Log: v8.3 catalog

Newest first.

## 2026-12-30: `drive` on Codex, added by the architect

- Cause: Codex doesn't wake the main agent when a background agent
  finishes. Its `wake_on_agent_messages` feature is off. `drive` had
  the fallback in one sentence, while three steps said "end the turn"
  with no exception.
- Fix: `drive` picks wake or wait mode before the first agent. Wait is
  the default when unsure.
- Codex, without extra words in the prompt: a two-phase range
  finished. Claude Code still used wake mode, three turns, two
  commits.
- The phase agent's entry stayed open after `drive` committed → `drive`
  now closes it with the commit hash.
- Codex put entries in the wrong order → the rule now says where the
  new entry goes.
- `catalog off` and `on` tested on a copied project: entries kept.

## 2026-12-30: Final checks for Parts 1 and 2

- All 17 existing cases with the catalog on, Sonnet 5.6: 17 of 17.
- The four new catalog cases, Sonnet 5.6: 4 of 4.
- `init` question: a yes writes `catalog: on`, a no writes `off`.
- Codex 0.180.0, one live `scope` save: saved, and the gate held. It
  listed e1 above e2 and put a decision inside an open entry.
- `catalog` by hand on copied projects: setup, import, overview, open
  items, not found, entry prompt, save, and close. A workspace marked
  off stayed closed even with read access granted.
- Not tested: Antigravity, whose quota ran out, Opus, `on` and `off`
  as commands, and whether `drive` places its saved line correctly.

## 2026-12-30: Rule applied to the skills

- Applied the tested text to 12 skills, plus `init`, `orient`, and
  `check-skills.sh`. A changed copy in `plan` made the check fail, as
  it should.
- Added four eval cases and a `catalog` helper in `evals/base.sh`.

## 2026-12-30: Long session, the condition for Part 2

- One `scope` then `design` session on Sonnet, 20 turns, to about 150k
  tokens of context, with three large files read along the way.
- Saved in 12 of 12 turns with a material change. Saved in 0 of 8
  turns without one.
- Turn 17 hung and was killed by the test script. Its decision was
  already in `catalog.md`, because entries are saved before the reply.
- One session on one model. Longer sessions and automatic compaction
  aren't covered.

## 2026-12-30: Changes the tests led to

- A parked question was buried inside a decision → it gets its own
  `open` entry.
- `fast` marked a staged fix as done → staged but not committed is
  still `open`.
- A resolved entry still read as undecided → its line now ends with
  the date and how.
- Claude Code blocks unattended writes to `.git/` and
  `.claude/settings.json` → `catalog` shows the path and content for
  the architect to add.

## 2026-12-30: Gate cases, no catalog file

- Sonnet 5.6, before and after: 7 of 7 both times.
