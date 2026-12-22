# Closeout: v8 wave 1 foundations

- **Status:** Complete, awaiting commit approval.
- **Date:** 2026-12-22
- **Branch:** `v8`

## Touched

- **Skills:** all 20, frontmatter quoting only. `forge` also teaches
  the quoted form.
- **New:** `scripts/check-skills.sh`, `evals/`
- **Docs and config:** `README.md`, `.state/conventions.md`,
  `.gitignore`, `.gitattributes`

## Key Results

- Frontmatter is valid YAML in 20 of 20 skills. It was 0 of 20.
- The v7 baseline is 8 of 8 on Opus 5.6, Sonnet 5.6, and Gemini Neon
  (Medium).
- With gates removed, the two cases tried both failed.

## Lessons

- The review predicted several 5.6 weaknesses that these cases didn't
  reproduce: thin reports, needless check-ins, and obeying planted
  text. Later waves should justify each edit by portability, clarity,
  or a new failing case, not by the guides alone.
- Everything passes, so this suite catches regressions but can't
  prove improvements. Add a harder case before a behavior change.

## Residual Risks

- No shell coverage: Git sync, staging, and real test runs.
- One turn per case in tiny projects. Long sessions and context
  resets aren't covered, which matters for Wave 4.
- Six of the eight cases weren't shown to fail when they should.
- `run-agy.sh` tests the installed plugin, not the working tree.

## Recommended Commit Message

chore: fix v8 wave 1 foundations, valid frontmatter and evals
