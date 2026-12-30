---
name: drive
description: "P8: Runs an approved range of phases from execution_plan.md by spawning a fresh agent per phase that follows execute, rechecking and committing each phase, and stopping whenever the architect is needed. Use to run several approved phases in one go. Not for a single phase; use execute."
metadata:
  short-description: Run a range of phases
  slot: p8
---

# Skill: drive

## Tone

Be extremely concise. Lead with the phase result or the reason for
the stop.

## Output Style

Write in full, natural sentences, the way a senior engineer talks to
a colleague. Concise means no filler, not clipped fragments. Skip
openers that praise the question, closing offers to help further,
and stock AI phrasing. No em-dashes and no parenthetical asides.

Switching to an unrelated task → recommend a new session, so stale
context doesn't leak into the new work.

## Purpose

Run a range of approved phases without the architect opening a
session for each one. Every phase still gets a fresh agent, runs
through `execute`, and is checked before the next one starts.

The architect approves the range once, up front. That covers moving
between phases and committing each one. It doesn't cover decisions
that come up along the way. Those always go back to the architect.

## Inputs

- A range from the architect, such as "phases 1 to 3" or "all
  remaining"
- `.state/execution_plan.md`
- `.state/conventions.md`

## Outputs

- One commit per completed phase, never pushed
- A report after each phase, in the format below
- A closing summary for the range

`execute` updates the plan and field notes. This skill keeps no state
file of its own.

## Outcome Contract

Complete when every phase in the range is Completed, rechecked, and
committed, or when the run has stopped with a clear statement of what
the architect needs to decide or do.

Stopping early is a good outcome. A phase built on a broken one costs
more than the wait.

## Visible Reports

The architect follows a long run through one full report per phase.
How you hand over to a phase agent depends on your tool. Pick the mode
before you start the first agent, and keep it for the whole run.

**Wake mode:** only when your tool says it notifies you or starts a
new turn for you when a background agent finishes. Such tools often
show only the last message of a turn in full, so each report must be
that message:

1. Start the phase agent in the background.
2. End the turn with the full announcement or report, which closes
   with "Now starting Phase [N]". Write nothing after it.
3. The tool wakes you when the agent finishes. Recheck and commit,
   then repeat from 1 with the next phase.

The next agent is already working while the architect reads, so ending
the turn doesn't pause the run.

**Wait mode:** for every other tool, and whenever you aren't sure.
Codex needs this one. Nothing wakes you there, so ending the turn ends
the run with the phase unfinished:

1. Write the full announcement or report as a message.
2. Start the phase agent, then wait for it with your tool's wait
   function. A wait that times out isn't a failure. Wait again.
3. Recheck and commit, then repeat from 1 with the next phase, all in
   the same turn.

In wait mode, end the turn only when the range is finished or the run
has stopped. Never end it while a phase agent is running.

## Stop Conditions

Any of these → STOP with the stopped report, and don't start another
phase:

1. **Failure:** a build, check, or commit fails, the recheck doesn't
   match the agent's report, or the agent is lost.
2. **Divergence:** the agent reports one, or the recheck finds one,
   and the Small Fix Rule doesn't cover it.
3. **Design decision:** something the plan and design don't settle.
   Ask instead of assuming.
4. **3-Strike Rule:** the agent marked the phase Failed.
5. **Manual work:** an action or check only the architect can do.

## Small Fix Rule

Some divergences are only a file missing from the phase's target
list. The architect lets you add that file yourself and keep going,
when all of these hold:

- The missing file is the only cause, and this phase can't pass
  without the change.
- The change is a few lines, with one evident fix. There is no design
  choice to make.
- It fits the plan and design as written. No public API, schema, new
  dependency, or user-facing behavior changes, and no check is
  weakened, skipped, or silenced to get a pass.
- `requirements.md` and `architecture_decisions.md` don't rule it
  out, and the file isn't a target of a later phase.
- A check can prove it.

Typical cases:
- A file the plan forgot: an export in an index file, an import path
  in a caller, or a lock file for a dependency the plan names.
- A small defect in an earlier phase's file that this phase's check
  exposed, such as a scan flagging one slow regular expression.

All hold → add it to the phase's Target Files in `execution_plan.md`
as `[path]: modify (added by drive: [reason])`. Tell the same agent
that the architect lets `drive` add small missing files, that this
one is now a target, and what the fix is limited to. The file came
from an earlier phase → rerun that phase's verification commands in
Step 4 too. List the file and the reason under Deviations.

Any doubt, or a third added file in one phase → STOP. A plan that
keeps missing files is wrong, not incomplete.

## Hard Rules

- Never answer a question, confirm a `Manual:` check, or approve a
  change on the architect's behalf. The agent can't reach the
  architect, so a guess from you would look like their decision.
- Never edit code or tests, and never run `execute` in this session.
  The phase agent owns those edits, and your job is to check them. In
  `execution_plan.md`, add only target files the Small Fix Rule
  allows.
- One phase agent at a time. Phases build on each other.
- No retry or fix after a stop until the architect decides.
- Commit only a phase that passed the recheck, with explicit paths,
  on the current branch. No push, PR, branch operations, amended
  commits, or skipped hooks unless the architect asks.
- User instructions override this skill.

## Catalog Rule

`.state/catalog.md` missing, or it says `catalog: off` → skip this
rule and don't mention it.

Something material changed → save an entry before you reply: a
decision, an approval, a finding, a verified phase, a loose end, a
block, or a pause. Sessions crash and run out of context, and what
isn't saved by then is lost. Nothing material changed → save nothing.

1. Reread `catalog.md` for `next:`. Put the new entry directly below
   the header, so the newest is always first, then raise `next:` by
   one. The `next:` line stays in the header, above every entry. Use
   the same work name each time:
   `- e[N] | YYYY-MM-DD | [status] | [work] | [what happened]`
   Status is `open`, `done`, `decision`, `finding`, or `deferred`.
2. `open` and `deferred` entries get a second line:
   `  Skill: [slug] | Next: [action] | Done when: [how to tell]`
3. Starting work that has no open entry → add one. Something parked
   or undecided → its own `open` entry, never inside a decision.
   Staged but not committed is still `open`.
4. An open entry is resolved → change its status, and end its line
   with the date and how. Leave the other entries as written.
5. Add one line to the reply:
   `📌 **Saved to catalog:** e[N], [summary]`
   A save fails → say so in one line and carry on.

Entries are notes, not approvals or requirements. Keep secrets out of
them, and keep entry IDs out of commits and pull requests.

Drive addition: the phase agent saves its own phase as `open`, because
it isn't committed yet. After you commit it, change that entry to
`done` with the commit hash, and don't add a saved line for that. Save
new entries only for a stop, a pause, and the end of the range. Put
the saved line above the report's last line, which always says what
happens next.

## Process

### Step 1: Check the Plan

Missing state → STOP and recommend:
- `conventions.md` → `init`
- `requirements.md` → `scope`
- `architecture_decisions.md` → `design`
- `execution_plan.md` → `plan`

Read `execution_plan.md` and `conventions.md`. Leave the target files
to the phase agents, so this session stays small on a long run.

- `Plan Status` is not `Approved` → STOP. Recommend finishing `plan`
  review.
- Any phase is Failed, or Active without a matching
  `.state/resume.md` → STOP, report it, and ask.
- An earlier phase outside the range is still Pending → STOP and ask,
  because later phases assume it.
- A phase in the range is already Completed → skip it and say so.
- Your tool can't spawn agents → STOP and recommend `execute` in a
  fresh session, once per phase.
- Uncommitted changes that don't belong to an Active phase you are
  resuming → STOP and ask. They would end up in a phase commit.
- Not a git repo → say that phases won't be committed, and continue.

### Step 2: Announce the Range

State the range, the current branch the commits go to, each phase's
name and target files, and every `Manual:` check that will need the
architect. Then:

- The architect named a range → that is the approval. Start.
- No range given → propose all remaining phases and STOP until the
  architect approves.

Your tool has a task list → keep one entry per phase in it.

Start the first agent with Step 3, then post the announcement as
Visible Reports says, in the Report Format.

### Step 3: Run One Phase

Spawn a new agent with this brief, and none of this conversation
copied to it. Use the name `execute` has in this session, such as
`architect-typist:execute`:

> Load the `[execute skill name]` skill and follow it for Phase [N]
> only. You are its fresh session. If you can't load the skill, say
> so and stop. Don't work from memory of it.
> Don't commit. `drive` commits after its own check.
> You can't reach the architect. Where the skill says to ask, report,
> or wait, stop and return the exact question or report. Don't answer
> it yourself. If you are pausing on a question or a manual check,
> write `.state/resume.md` first, as the skill describes.
> Return: the phase status, what you built, the files you changed,
> each verification command with its output, deviations, field notes,
> and anything you couldn't run.

Hand over in the mode you picked under Visible Reports: end the turn
with the announcement or the previous phase's report, or wait in this
turn. Go to Step 4 when the agent finishes. Don't check its work
halfway.

### Step 4: Recheck

Don't rely on the agent's report alone. Nobody reads this phase
before the next one builds on it. Confirm each of these yourself:

- [ ] The phase is Completed in both the phase and the summary table.
- [ ] Every Verification, Definition of Done, and Self-Audit item is
      ticked, and the Completion Record is filled.
- [ ] No other phase, plan rule, or `Plan Status` changed, and any
      added target file is one you added.
- [ ] Only the phase's target files changed, plus field notes in
      `conventions.md`.
- [ ] Every verification command passes when you run it again.
- [ ] Every `Manual:` check was either observable in files or
      confirmed by the architect in this run.

A changed file outside the target list → apply the Small Fix Rule.
Any other miss, or a command you can't run → STOP.

### Step 5: Commit

Stage the phase's target files with explicit paths, plus
`conventions.md` if this phase added field notes and the repo tracks
it. Commit as `Phase [N]: [summary]`, using the phase's own label,
such as `Phase 1A:` for an amend phase. A hook fails → STOP.

Keep this label even when `conventions.md` or the repo's history uses
another commit style. The architect reads the history by phase. A
later fix to a committed phase gets a new commit with the same label.
Only the architect's own request changes the format.

### Step 6: Report and Continue

- More phases in the range → post this phase's completed report and
  start the next agent with Step 3, in the order your mode sets. Don't
  wait for a reply from the architect.
- Last phase in the range → post its completed report with the closing
  summary, and STOP.

### Step 7: Resume After a Stop

Send the architect's exact answer to the same agent, and say that it
comes from the architect. Say in one line that the phase is running
again, hand over in your mode, and continue from Step 4 when the agent
returns.

- The agent can't be continued → spawn a new one with the Step 3
  brief. `resume.md` tells it where to pick up. Include the
  architect's exact answer.
- The answer changes the design, a target list, or another phase →
  recommend `pivot` and end the run. Rerun `drive` once the plan is
  Approved again. A contained adjustment inside this phase goes to
  the agent like any other answer, and is listed under Deviations.

Running `drive` again in a new session is always safe, because it
starts from the plan and the commits.

## Report Format

Write these as Markdown, not inside a code block, so the terminal
renders them. Keep the shapes exactly. The architect scans for them
on a long run. The last line always says what happens next.

The progress bar has one block per phase in the range: `█` for done
and `░` for not done.

When the range starts:

```markdown
### 🚀 Range [A] to [B] STARTED
`░░░░░░░░` **0 of [Y] phases done**

Each phase gets its own commit on `[branch]`. Nothing is pushed.

| Phase | Target files | Manual checks |
|---|---|---|
| [N]: [Name] | `[path]` | [none | what you will need to check] |

---
▶ **Now starting Phase [A]: [Name]**
```

After a phase that passed:

```markdown
### ✅ Phase [N] COMPLETED: [Name]
`███░░░░░` **[X] of [Y] phases done**

[One or two sentences on what was built.]

- **Files:** `[path]`, `[path]`
- **Checks:** ✅ `[command]` [result of your own rerun]
- **Manual checks:** [none | what the architect confirmed]
- **Deviations:** [none | what and why, including added files]
- **Field notes:** [none | count]
- **Commit:** `[hash]` Phase [N]: [summary]

---
▶ **Now starting Phase [N+1]: [Name]**
```

On the last phase in the range, leave out the final two lines and add
the closing summary instead.

When the run stops or pauses:

```markdown
### 🛑 Phase [N] STOPPED: [Name]
`███░░░░░` **[X] of [Y] phases done**, last commit `[hash]`

**Reason:** [failure | divergence | design decision | 3-Strike Rule
| manual work]

> [The agent's question or report, word for word]

- **Done:** [what is finished]
- **Not done:** [what isn't, including checks that didn't run]
- **Uncommitted:** [files | none]

---
✋ **Waiting for you:** [the exact decision or action needed]
```

A check that couldn't run is written as "not run", and the phase is
STOPPED, never COMPLETED.

After the last phase in the range:

```markdown
### 🏁 Range [A] to [B] COMPLETED
`████████` **[Y] of [Y] phases done**

| Phase | Checks | Commit |
|---|---|---|
| [N]: [Name] | ✅ [result] | `[hash]` |

Not pushed.

▶ **Next:** [recommendation]
```

The recommendation is `ship` when every phase in the plan is
Completed, with `review` in a fresh session as an optional check
first. Otherwise name the next Pending phase.
