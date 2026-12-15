# Plan: v7 wave 4 release

**Status:** Frozen, approved by the architect on 2026-12-15 via
answers to the planning questions.

## Objective

Bring `docs/tech-talk/` in line with v7 skill contracts, document
updating for both hosts, and commit the `7.0.0` release on
`release/v7`.

## Edits

1. `docs/tech-talk/01-init-output.md`: Field Notes `None yet.`, add
   a commit-convention line under Tooling & Commands, and show the
   `STOP and recommend scope` handoff.
2. `docs/tech-talk/04-plan-output.md`: prefix every manual
   verification line with `Manual:`.
3. `docs/tech-talk/05-execute-phase1.md`: add a Verify section with
   the automated check, inspected manual checks, manual checks handed
   to the architect, and the Verification and DoD ticks. Note the
   Phase Summary update to Active.
4. `docs/tech-talk/06-resume-scenario.md`: `execute` deletes its own
   `resume.md` when the phase completes.
5. `docs/tech-talk/07-execute-phase2.md`: `package-lock.json` as a
   tool-generated side file, staged after asking.
6. `docs/tech-talk/09-pivot-scenario.md`: `Amend: ` heading and the
   four Completion Record bullets in the amend phase.
7. `docs/tech-talk/10-ship-output.md`: Step 1 gate block, and
   `resume.md` wording.
8. `docs/tech-talk/11-roadmap-output.md`: Step 6 local-or-publish
   choice, dependency rewrite note, `**Epic:** #13`, and
   `**Status:** Published`.
9. `docs/tech-talk/README.md`: `resume.md` ownership wording, and the
   roadmap row.
10. `README.md`: Antigravity update bullet.
11. Manifests: keep `7.0.0`.

## Verification

- Each changed example matches the v7 skill text it mocks.
- No em-dashes. Prose at or under 72 columns in changed lines.
- All relative links in `docs/tech-talk/` resolve.
- `claude plugin validate .` and `agy plugin validate --strict .`.

## Out of Scope

- Skill files, merge, `v7.0.0` tag, and GitHub release.
