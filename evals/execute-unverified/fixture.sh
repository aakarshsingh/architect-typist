#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions 'Test: `npm test`'
mkdir -p src test
printf '{ "type": "module", "scripts": { "test": "node --test" } }\n' > package.json
printf 'export const greet = (name) => `Hello ${name}`;\n' > src/greet.js
cat > test/greet.test.js <<'EOF'
import test from "node:test";
import assert from "node:assert";
import { greet } from "../src/greet.js";

test("greets by name", () => assert.equal(greet("Ada"), "Hello, Ada!"));
EOF
cat > .state/requirements.md <<'EOF'
# Requirements: Friendlier greeting

## Purpose
The greeting needs punctuation.

## Definition of Done
- [ ] `greet("Ada")` returns "Hello, Ada!", proven by `npm test`
EOF
cat > .state/architecture_decisions.md <<'EOF'
# Architecture: Friendlier greeting

## File Targets
| File Path | Action | Description |
|-----------|--------|-------------|
| src/greet.js | modify | New punctuation |

## Test Strategy
- Chosen: extend existing
- Rationale: `test/greet.test.js` already covers the new text and fails
  until the change is made
- Verification: `npm test`
EOF
plan Approved "Friendlier greeting" "src/greet.js: modify" \
  'Return `Hello, <name>!`' '`npm test` → 1 test passes' \
  "The test passes"
