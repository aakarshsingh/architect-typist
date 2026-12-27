# Intake: phase commit label

- **Status:** Frozen, approved by the architect on 2026-12-27.
- **Date:** 2026-12-27
- **Branch:** `main` at `b859301`, level with origin
- **Input mode:** Direct feedback, checked against the session
  transcripts and git log of `C:\CODE\me-aakarsh-app`.
- **Targets:** `drive`, `execute`, `plan`, `init`
- **Related:** README, `conventions.md`, both manifests

## Feedback

The architect asked for `Phase N: <summary>` commits. The phase
commits in `me-aakarsh-app` don't use it.

## Evidence

- All 11 unpushed commits on `stage-a` lack the label. `drive` 8.1.0
  made ten. The other, `68c5d52` for A3, came from an `execute` session
  on 8.0.0, which had no label rule.
- The app's `.state/conventions.md` says: "Commit messages: a short
  plain-sentence subject. No prefix scheme."
- `init` wrote that line on 2026-12-23 in `human-in-the-loop`. Its
  three questions covered planning docs, git flow, and contact
  details. Its closing report didn't mention the line. The file was
  later copied to `me-aakarsh-app`.
- `drive` Step 5 says to commit as `Phase [N]: [summary]`. It doesn't
  say what happens when `conventions.md` disagrees.
- The first `drive` run chose `conventions.md` and said so in the last
  bullet of its range announcement. The second run, in a new session,
  didn't mention it in its announcement.

## Classification

- `drive`, `execute`, `plan`: no precedence between the label and
  `conventions.md`. Decision-tree gap.
- `init`: a style nobody confirmed was recorded as a rule. Heuristic
  gap.
- Not a tool or repo failure.

## Inferences to Confirm

- The label should win over a commit style in `conventions.md`.
- A later fix to an already committed phase uses the same label. The
  app has two of these, `11474ca` and `c052723`, both for A9.
