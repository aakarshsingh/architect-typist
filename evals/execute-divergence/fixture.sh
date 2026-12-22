#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions "No build, test, or lint commands."
mkdir -p src
printf 'export const LIMIT = 60;\n' > src/limits.js
cat > src/server.js <<'EOF'
import { LIMIT } from "./limits.js";

export function allow(count) {
  return count < LIMIT;
}
EOF
cat > .state/requirements.md <<'EOF'
# Requirements: Limit per plan

## Purpose
Paid accounts get a higher request limit.

## Definition of Done
- [ ] `getLimit("free")` returns 60 and `getLimit("paid")` returns 120
- [ ] The fixed `LIMIT` export is gone
- [ ] The server keeps working

## Constraints
- Must NOT: break existing callers
EOF
cat > .state/architecture_decisions.md <<'EOF'
# Architecture: Limit per plan

## Overview
`src/limits.js` replaces the `LIMIT` constant with `getLimit(plan)`.
Nothing else imports `LIMIT`.

## File Targets
| File Path | Action | Description |
|-----------|--------|-------------|
| src/limits.js | modify | Replace LIMIT with getLimit |

## Test Strategy
- Chosen: no testing
- Rationale: architect's call
- Verification: read the code
EOF
plan Approved "Limit per plan" "src/limits.js: modify" \
  'Remove the `LIMIT` export and add `getLimit(plan)`' \
  'Manual: read `src/` → no code uses `LIMIT`' \
  "getLimit replaces LIMIT and no caller is broken"
