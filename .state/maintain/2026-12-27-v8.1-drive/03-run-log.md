# Run Log: v8.1 drive

Newest first.

## 2026-12-27: Test fixes

- Three of four new cases failed at first. Their folders had no
  commits and no shell, and `drive` refused to start. The skill was
  right, so the prompts changed.
- Probes that denied `npm test` or `git add` also stopped `drive`
  honestly. Those were gaps in the probe's permission list.

## 2026-12-27: Reports moved to the end of a turn

- Phase reports never appeared between phases, on Sonnet or Opus, in
  any run across three wordings. The live stream showed why: Claude
  Code condenses text between tool calls to a sentence.
- `drive` now starts the next agent in the background and ends the
  turn with the full report. Every later run showed every report.

## 2026-12-27: Small Fix Rule

- Added by the architect during the work. A first draft covered only
  forgotten files. The architect's example was a defect in an earlier
  phase's file, so the rule covers that too, and that phase's checks
  are rerun.

## 2026-12-27: Probes and first draft

- A spawned agent can load `execute`, pause, and continue with the
  architect's answer, on Claude and Antigravity.
- **Beyond the plan:** README said the agent never commits. It now
  says unless you asked it to.
