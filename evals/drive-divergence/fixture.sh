#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
three_limits
# Phase 1's check can't pass without a file that phase 3 owns.
sed -i 's/^- \[ \] Manual: read `docs\/one.md`.*/- [ ] Manual: read `docs\/one.md` and `docs\/three.md` → both say "Requests per minute: 120"/' \
  .state/execution_plan.md
