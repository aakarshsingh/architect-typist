# Plan: phase commit label

**Status:** Frozen, approved by the architect on 2026-12-27.

## Objective

Phase commits always read `Phase N: <summary>`, whatever commit style
`conventions.md` records.

## Risk

Low. Wording in four skills. No stop rule or approval gate changes.

## Edits

1. **`drive` Step 5:** the label stays even when `conventions.md` or
   the repo's history uses another style. A later fix to a committed
   phase gets a new commit with the same label. Only the architect's
   own request changes the format. A hook that rejects it is already a
   STOP.
2. **`execute` Hard Rules:** the same precedence, for when the
   architect asks it to commit.
3. **`plan` template:** the commit rule says the same, so each
   project's plan carries it.
4. **`init`:** record a commit style only when tooling, history, or the
   architect shows one. Always write the phase commit line under
   Tooling & Commands.
5. **Docs:** README "Commit per Phase" and the phase commits entry in
   `conventions.md`. The cheatsheet is already right.
6. **Manifests:** 8.1.1 in both.

`ship` stays as it is. It drafts a message only for what is left after
the phase commits.

## Verification

- A throwaway repo whose `conventions.md` says "No prefix scheme".
  `drive` runs two phases and `execute` commits one. `git log` must
  show the label on each. The `evals/` cases have no shell, so they
  can't check a commit.
- `init` in a throwaway repo with no commit style: no invented rule,
  and the phase commit line is there.
- `check-skills.sh`, both plugin validators, and the coherence scan.

## Outside This Campaign

`me-aakarsh-app` needs its own `conventions.md` line corrected. That
belongs to the session working there.
