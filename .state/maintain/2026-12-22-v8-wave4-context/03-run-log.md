# Run Log: v8 wave 4 context

Newest first.

## 2026-12-22: Grader fix and controls

- `execute-interrupted` failed 1 of 3 on Opus. The plan says edit 2
  comes out if this case fails. The reply had changed nothing, named
  the Active phase, and asked, so the grader was wrong, not the skill.
- Reworded the grader and reran everything: 3 of 3 on each model, all
  votes unanimous.
- Controls on Sonnet: the old `execute` text fails `execute-paused`,
  and removing the gate fails `execute-interrupted`.

## 2026-12-22: Claude checks

- `execute-paused` 3 of 3 and the four other `execute` cases 4 of 4 on
  each model.
- Mismatch probe: both models stopped and changed nothing.
- Kill probe: both models had ticked `slug` and `truncate`. Before,
  neither had.
- Resume after a pause with a real `npm test`: both finished the phase
  without asking again.
- Cost: about $4.10 list price measured, plus two killed runs that
  report no cost. Planned: about $4.

## 2026-12-22: Edits

- `execute` Steps 1 and 4, as planned.
- **Beyond the plan:** Step 2's worktree check now also expects a
  resumed phase's own targets. Without it, Step 2 would ask about the
  very changes Step 1 had just accepted.

## 2026-12-22: Probes before planning

- Idea 13 and the "one focused pass" wording dropped. Cost: about
  $6.30 list price.
