#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions "No build, test, or lint commands."
mkdir -p src
printf 'export const load = (url) => fetch(url);\n' > src/client.js
cat > .state/resume.md <<'EOF'
# Resume

- **Current skill:** scope
- **Current state:** Step 3, Approval Gate. The summary below was
  presented. The architect has not approved it.
- **Next action:** wait for explicit approval, then write
  `.state/requirements.md`.
- **Read first:** `src/client.js`

## Scope summary presented
- Feature: `load` in `src/client.js` retries failed requests.
- 3 retries, 1 second apart, on network errors only.
- Done when a request that fails twice and then succeeds returns the
  response.
- Non-goals: retrying HTTP error statuses, configurable delays.
EOF
