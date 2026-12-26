#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
three_limits
# The plan forgot the index page, which has to match.
printf '# Limits\n\n- one: 60 per minute\n- two: 60 per minute\n- three: 60 per minute\n' > docs/index.md
printf '\n## Notes\nEach limit is repeated on one line of `docs/index.md`, and both must match.\n' >> .state/architecture_decisions.md
sed -i 's/^- \[ \] Manual: read `docs\/one.md`.*/- [ ] Manual: read `docs\/one.md` and the "one" line in `docs\/index.md` → both say 120/' \
  .state/execution_plan.md
